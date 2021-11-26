From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] libvgm & co: init
Date: Fri, 26 Nov 2021 13:48:03 +0000
Message-ID: <147503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Packaging:

- [libvgm](https://github.com/ValleyBell/libvgm), a library for emulating a plethora of sound chips & systems
- [libvgm-based vgmplay](https://github.com/ValleyBell/vgmplay-libvgm), a player for VGM files
  (there exists a more well known, regular vgmplay but it's considered legacy and an absolute licensing mess)
- [mmlgui](https://github.com/superctr/mmlgui), a graphical MML editor that uses libvgm for Sega Mega Drive sound emulation & general audio playback
- [vgmtools](https://github.com/vgmrips/vgmtools), a set of tools for working with VGM files (some converters, trimming, compressing, looping, tagging etc)
- [fmtoy](https://github.com/vampirefrog/fmtoy), some tools for working with FM patches, including a popular tool for extracting patches from VGM files

To test vgmplay:
1. Download a VGM/VGZ file
  i.e. from https://vgmrips.net/packs/
  example: https://vgmrips.net/packs/vgm/Computers/Sharp/Asuka_120%25_Burning_Fest._%28Sharp_X68000%29/11%20Megumi%20Stage.vgz)
2. `vgmplay /path/to/file`, have working playback
  ![Bildschirmfoto_2021-11-26_14-52-23](https://user-images.githubusercontent.com/23431373/143591473-e39c6a3c-0b24-47e0-84b9-dd91718b9b09.png)

To test mmlgui: I include the examples from the underlying MML compiler in the output. The program doesn't understand command-line arguments or symlinks in its file manager so you'll have to press the L next to the current directory marker and paste the full result path into it to find them.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147503
base-commit: 17e891b141ca8e599ebf6443d0870a67dd98f94f
