cask "collie" do
  version :latest
  sha256 :no_check

  url "https://github.com/ysraelmoreno/collie/releases/latest/download/Collie.dmg"
  name "Collie"
  desc "Orchestrator for coding agents in parallel terminals"
  homepage "https://github.com/ysraelmoreno/collie"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Collie.app"

  uninstall launchctl: "dev.collie.daemon",
            quit:      "dev.collie.app"
end
