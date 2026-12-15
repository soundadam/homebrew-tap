# frozen_string_literal: true

# The release workflow's homebrew job fills in 0.4.0 and the SHA-256 of each
# archive and writes the result to Casks/chatvault.rb in soundadam/homebrew-tap.
cask "chatvault" do
  version "0.4.0"

  on_arm do
    sha256 "c82be1b86307603bc17d752d50c3f1b07564300063b713eca3a80e2fba997bb6"

    url "https://github.com/soundadam/chatvault/releases/download/v#{version}/chatvault-#{version}-macos-aarch64.tar.gz"

    binary "chatvault-#{version}-macos-aarch64/chatvault"
  end
  on_intel do
    sha256 "e97701d11da449a8ce94b4d953c187cb36015312b9c6e489795bdb4670f2c763"

    url "https://github.com/soundadam/chatvault/releases/download/v#{version}/chatvault-#{version}-macos-x86_64.tar.gz"

    binary "chatvault-#{version}-macos-x86_64/chatvault"
  end

  name "chatvault"
  desc "Keep WeChat and QQ messages in a local vault with tiered exports and read-only MCP"
  homepage "https://github.com/soundadam/chatvault"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey
  depends_on formula: "ffmpeg"

  # Ad-hoc signed and not notarized: clear the quarantine bit so Gatekeeper
  # treats it like a file that chatvault update put in place.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  caveats <<~EOS
    chatvault is Apache-2.0 licensed.

    It reads the macOS WeChat 4 and QQ (NTQQ) clients' local databases, which
    need their keys extracted or imported once: see the README. The vault is
    ~/Documents/ChatVault; uninstalling leaves it in place.
  EOS
end
