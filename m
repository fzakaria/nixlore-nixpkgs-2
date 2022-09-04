From: "hllizi" <hllizi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] mintestWithMods: add -- Minetest bundled with mods
Date: Sun, 04 Sep 2022 12:51:10 +0000
Message-ID: <189724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The PR adds a simple function `pkgs.minetestWithPackages` to bundle minetest with mods and add them to the MINETEST_MOD_PATH. The function takes the lead from functions like `ghcWithPackages`, so `minetestWithPackages (mods: [mods.whitelist])` makes the whitelist mod available in the mod path.

The mods that can be installed are bundled in the newly introduced package minetest-mods, which as yet contains only a small selection of mods that I actually use atm but would ideally be generated automatically from contentDB.

The entries in minetest-mods are generated using [pkgs/games/minetest/mods/build-minetest-mod.nix](https://github.com/NixOS/nixpkgs/compare/staging...hllizi:nixpkgs:minetest_mods_tidied?expand=1#diff-f991b24938538766f1eabb91937fdb7fd6273734c44985efb063275d459581f0), imported there as `buildMod`, which expects a set with the attributes `pname` containing the name of the mod and `src` for the source. This function is derived from the similar function for vim plugins.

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189724
base-commit: 9a71828f00f06e46a401ad4f4e8785cab04a75ca
