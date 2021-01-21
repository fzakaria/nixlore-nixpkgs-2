From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cleanup Adobe Flash Player plugin support in Nixpkgs
Date: Thu, 21 Jan 2021 11:08:37 +0000
Message-ID: <110314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110314
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Progress (copied from @taku0's comment below)

Related packages:

- [ ] `pkgs/applications/networking/browsers/mozilla-plugins/flashplayer/`
- [x] `pkgs/applications/networking/browsers/chromium/plugins.nix`
- [ ] `pkgs/os-specific/linux/hal-flash`
- [ ] `pkgs/applications/networking/browsers/firefox/wrapper.nix`
- [x] `pkgs/applications/networking/browsers/chromium/default.nix`
- [ ] `pkgs/development/libraries/qt-5/modules/qtwebkit.nix` (`flashplayerFix`)
- [ ] `pkgs/development/libraries/qt-4.x/4.8/default.nix` (`flashplayerFix`)

Related documents:

- [ ] `doc/using/configuration.xml`
- [ ] `nixos/doc/manual/configuration/customizing-packages.xml`

## Chromium

I haven't looked into this but the Flash support should be completely removed since Chromium 88+ (#110010):
> Flash support/ capability will be complete removed from Chromium.  It will no longer be possible to enable Flash Player with Enterprise policy in Chrome 88+.
> **Source**: https://www.chromium.org/flash-roadmap#TOC-Flash-Support-Removed-from-Chromium-Target:-Chrome-88---Jan-2021-
> **Also**: https://chromestatus.com/feature/5643527180517376

So I guess we can cleanup `pkgs/applications/networking/browsers/chromium/plugins.nix` and the related logic (`enablePepperFlash`) now?

cc @taku0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110314
