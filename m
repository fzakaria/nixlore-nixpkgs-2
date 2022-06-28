From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yubikey-manager-qt: fix application icons
Date: Tue, 28 Jun 2022 07:42:11 +0000
Message-ID: <179424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179424
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Copy the icons into the canonical XDG icon folders and autogenerate smaller sizes from the main icon file.

###### Things done

Before this change:

```
❯ nix-build -A yubikey-manager-qt
/nix/store/w8gcx6azgqvclpp7x0k45jazhmcr3lsm-yubikey-manager-qt-1.2.4

❯ find result/share/ -not -type d -exec file '{}' \;
result/share/applications/ykman-gui.desktop: ASCII text
result/share/ykman-gui/icons/ykman.icns: Mac OS X icon, 67906 bytes, "info" type
result/share/ykman-gui/icons/ykman.ico: MS Windows icon resource - 4 icons, 16x16, 32 bits/pixel, 256x256 with PNG image data, 256 x 256, 8-bit/color RGBA, non-interlaced, 32 bits/pixel
result/share/ykman-gui/icons/ykman.png: PNG image data, 128 x 128, 8-bit/color RGBA, non-interlaced
```

After this change:

```
❯ nix-build -A yubikey-manager-qt
/nix/store/6ldd6w0659f470imm52m45nlynynavfw-yubikey-manager-qt-1.2.4

❯ find result/share/ -not -type d -exec file '{}' \;
result/share/applications/ykman-gui.desktop: ASCII text
result/share/ykman-gui/icons/ykman.icns: Mac OS X icon, 67906 bytes, "info" type
result/share/ykman-gui/icons/ykman.ico: MS Windows icon resource - 4 icons, 16x16, 32 bits/pixel, 256x256 with PNG image data, 256 x 256, 8-bit/color RGBA, non-interlaced, 32 bits/pixel
result/share/icons/hicolor/128x128/apps/ykman.png: PNG image data, 128 x 128, 8-bit/color RGBA, non-interlaced
result/share/icons/hicolor/128x128/apps/ykman-gui.png: symbolic link to ykman.png
result/share/icons/hicolor/16x16/apps/ykman.png: PNG image data, 16 x 16, 8-bit colormap, non-interlaced
result/share/icons/hicolor/16x16/apps/ykman-gui.png: symbolic link to ykman.png
result/share/icons/hicolor/24x24/apps/ykman.png: PNG image data, 24 x 24, 8-bit colormap, non-interlaced
result/share/icons/hicolor/24x24/apps/ykman-gui.png: symbolic link to ykman.png
result/share/icons/hicolor/32x32/apps/ykman.png: PNG image data, 32 x 32, 8-bit colormap, non-interlaced
result/share/icons/hicolor/32x32/apps/ykman-gui.png: symbolic link to ykman.png
result/share/icons/hicolor/48x48/apps/ykman.png: PNG image data, 48 x 48, 8-bit/color RGBA, non-interlaced
result/share/icons/hicolor/48x48/apps/ykman-gui.png: symbolic link to ykman.png
result/share/icons/hicolor/64x64/apps/ykman.png: PNG image data, 64 x 64, 8-bit/color RGBA, non-interlaced
result/share/icons/hicolor/64x64/apps/ykman-gui.png: symbolic link to ykman.png
result/share/icons/hicolor/96x96/apps/ykman.png: PNG image data, 96 x 96, 8-bit/color RGBA, non-interlaced
result/share/icons/hicolor/96x96/apps/ykman-gui.png: symbolic link to ykman.png
```

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179424
base-commit: 16de63fcc54e88b9a106a603038dd5dd2feb21eb
