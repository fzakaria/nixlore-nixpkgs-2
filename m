From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libsForQt5.qtpim: init at unstable-2020-11-02
Date: Thu, 02 Feb 2023 11:58:20 +0000
Message-ID: <214164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214164
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds [qtpim: Qt Personal Information Management](https://github.com/qt/qtpim) for Qt5. Later commits exist, but they break Qt5 compatibility afaict. Only the Qt5 version will be needed by Lomiri so that's what I'm packaging here.

~~This needs more patching, I'll come back to this when I know what's needed to get it working properly.~~

Edit: Patches are here, and it's looking quite awful. qtpim has no releases, and the last commit that builds under Qt5 actually has alot of problems. Many of them were remedied after the Qt6 transition, which are being pulled in as patches from upstream. Some other things are being fixed by using patches from Debian.
The Debian version of this packaging pulls in even more upstream patches, I've left out the ones that only seemed to fix non-critical deprecations: https://salsa.debian.org/qt-kde-team/qt/qtpim/-/tree/6aa4d2e6cdfb13b60b69c982fd685241a0be01d3/debian/patches

It might be better to just use the latest commit and revert any commits that introduce Qt6-specific code/behaviour. I'll give that a shot another time.

Edit 2: I have given that a try and I'm not convinced that it's much better. It'll diverge even further from what other distros are doing, which means more maintenance.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214164
base-commit: a4968e62a3dd229ccf35d636319779ea03b2628c
