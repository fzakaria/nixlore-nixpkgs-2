From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pcsx2: 1.7.2731 -> 1.7.3113
Date: Sun, 12 Jun 2022 13:11:28 +0000
Message-ID: <177399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177399
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
~NOTE: This PR is not meant to be reviewed now. Right now the application doesn't launch, and even if it did, the new Qt6 interface is in a state that upstream doesn't recommend to use yet. This draft is meant to be revisited later, and so that I can put in some notes.~

Upgrades PCSX2 to the latest upstream version ~and switches to the new Qt6 interface, since the old wxWidgets interface is going to be deprecated.
It also cleanups dependencies, adding all the ones that CMakeLists can detect on the system (thanks to the new flag that PCSX2 added, `USE_SYSTEM_LIBS`). This meant that I had to add `rapidyaml`, since it wasn't packaged before. I added it a bit haphazardly, since [there should be also some Python stuff in there](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=rapidyaml-git) (that PCSX2 doesn't need).
Submodules still need to be fetched. Not all of them are needed, but `fetchSubmodules` is either true or false (according to the AUR, the needed ones are 3rdparty/libchdr/libchdr 3rdparty/gtest 3rdparty/cubeb/cubeb 3rdparty/imgui 3rdparty/glslang/glslang 3rdparty/vulkan-headers 3rdparty/fmt/fmt)~.
Should the license still be `licenses.free`?

~Right now, the application doesn't launch, until this is merged: https://github.com/PCSX2/pcsx2/pull/6131.
It seems that the `PACKAGE_MODE` flag might be removed?~

Don't know about #104850 without migrating to Qt.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177399
base-commit: 2f6dce6bd1c49f18178825116cd3942d3f974001
