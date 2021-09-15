From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorg.xf86*: fix include dir
Date: Wed, 15 Sep 2021 16:58:40 +0000
Message-ID: <138029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138029
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

`installFlags` do not work since .pc files are generated during configure phase. We need to override them with configure flags.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
12 packages updated:
lxqt-config pa-applet-unstable plasma-desktop plasma-desktop plasma-desktop plasma-desktop xf86-input-evdev xf86-input-joystick xf86-input-libinput xf86-input-mouse xf86-input-synaptics xfce4-settings

2 packages marked as broken and skipped:
libsForQt512.plasma-desktop libsForQt514.plasma-desktop

9 packages built:
plasma-desktop lxqt.lxqt-config pa_applet xfce.xfce4-settings xorg.xf86inputevdev xorg.xf86inputjoystick xorg.xf86inputlibinput xorg.xf86inputmouse xorg.xf86inputsynaptics
```
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138029
base-commit: 254847bceaa6ebfcc123b5abbfeb1e49e9e4c5ba
