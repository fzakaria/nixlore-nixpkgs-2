From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [22.11] armcord: 3.1.4 -> 3.1.7
Date: Mon, 01 May 2023 13:09:47 +0000
Message-ID: <229286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229286
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
cherry picked from commit 83765a4

There seems to be a regression in 3.1.5+ that causes a crash whenever you press the screenshare button, even with the "legacy" screencapture option, unless an alternative build of armcord using electron 21 is used, but those are only available from the armcord build server, which only has stable and dev versions of builds, rather than releases.
If anyone could see if screensharing causes a crash for them also, it would be appreciated.

[3.1.6 -> 3.1.7](https://github.com/ArmCord/ArmCord/releases/tag/v3.1.7)
- Updated Electron
- Disabled automatic Wayland
- This update may fix some of the issues that you might've encountered when using screenshare in past ArmCord versions (v3.1.5-6).

[3.14 -3.1.5->](https://github.com/ArmCord/ArmCord/releases/tag/v3.1.5)[ 3.1.6](https://github.com/ArmCord/ArmCord/releases/tag/v3.1.6)
- Fixed arRPC not
- Updated arRPC enabling process scanning on
- Rewritten the
- Performance
- Updated
- Added disable-autogain

###### Things done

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229286
base-commit: d529862de0cdabaebac67a48d825af99c2c3b50d
