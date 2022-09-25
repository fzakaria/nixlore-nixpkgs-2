From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openblas: Enable & honour parallel building
Date: Sun, 25 Sep 2022 16:13:56 +0000
Message-ID: <192906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192906
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Currently, `openblas` doesn't set `enableParallelBuilding` (which means that it should build without any parallelism, which it obviously doesn't) and uses as many jobs as the build machine has cores due to some [custom detection code](https://github.com/xianyi/OpenBLAS/blob/v0.3.20/getarch.c#L1781-L1792).

![Bildschirmfoto von 2022-09-25 17-18-48](https://user-images.githubusercontent.com/23431373/192152942-f6bf57cb-9019-4957-bca8-6c10ef081f50.png)
This is a build with `--cores 6`. Note the lack of a `-j` setting in the main `make`, and a mysterious `-j 48` in a `make` subprocess.

This PR:

1. Sets `enableParallelBuilding` to properly enable build parallelism.
2. Sets the `MAKE_NB_JOBS` `makeFlag` to 0, which disables the custom job count detection and properly uses the main `make` invocation's `-j` count if set (which automatically acts like `-j1` if no parallelism is set).
The alternative is to keep dealing with the custom detection, setting `NO_PARALLEL_MAKE=1` in `buildFlags` / `checkFlags` when `enableParallelBuilding` / `enableParallelChecking` is enabled and `MAKE_NB_JOBS` to `$NIX_BUILD_CORES`, but there's really no benefit in doing so when we can just tell it to act "normal". :wink:

I've tested `--cores` values 1, 6, 9, 24 as well as unsetting `enableParallelBuilding`, all of which work & properly honour the desired core setting now.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192906
base-commit: 7ca1c4517b4584b64f42384d459d7891ca37a921
