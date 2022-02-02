From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] steam: many fixes
Date: Wed, 02 Feb 2022 22:26:13 +0000
Message-ID: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is an attempt to do a not-so-kind cleanup of nix's steam package.

related: https://github.com/ValveSoftware/Dota-2/issues/2018

Closes: NixOS/nixpkgs#161136 https://github.com/NixOS/nixpkgs/issues/157614  https://github.com/NixOS/nixpkgs/issues/148483 https://github.com/NixOS/nixpkgs/issues/140543 https://github.com/NixOS/nixpkgs/issues/135298 https://github.com/NixOS/nixpkgs/issues/126428 https://github.com/NixOS/nixpkgs/issues/108598 https://github.com/NixOS/nixpkgs/issues/83603 https://github.com/NixOS/nixpkgs/issues/73191 https://github.com/NixOS/nixpkgs/issues/69037 https://github.com/NixOS/nixpkgs/issues/69037

To test:
- run `nix run github:jonringer/nixpkgs/steam-fixes#steam`

TODO:
- [x] Get `csgo` to launch (opengl, native, older runtime)
- [x] Get dota2 to launch (vulkan, native, newer runtime)
- [x] Get proton game to launch (e.g. timberborn)
  - [x] Proton runtime 6
  - [x] Proton runtime 7
- [ ] Allow people to [mount their own steam directories](https://www.reddit.com/r/NixOS/comments/skqqoz/steam_doesnt_see_my_mounted_library_folder/)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157907
base-commit: a035e679a75cda650a80cd9d57b97f9146a07e89
