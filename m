From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Sun, 01 Oct 2023 04:11:59 +0000
Message-ID: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
**Tracking:  #197885**
**Time for a ROCm update.**
~*Not ready for review, unless you just want me to fix some things you happen to find.*~
**We're ready for review!**
~*Any huge changes we want to make, we should wait for ROCm 6.0 where there's a bit of a refactor.*~
**I'm bad at following my own advice.**

### TODO
- ~*switch to cudaPackages-like package set*~ ✅
- ~*base ROCm stack*~ ✅
- ~*openmp (depends on rocm-device-libs and rocm-runtime)*~ ✅
- ~*mlir (upstream problem?)*~ ✅
- ~*openai-triton (needs rebase on LLVM 16 or 17. Switch to triton-unstable?)*~ ✅
  - **Don't use `rocm-llvm` for this!**
- ~*separate rocBLAS for hydra (we're at 3.7GB!)*~ ✅
- ~*rest of the ROCm stack*~ ✅
- ~*make sure torchWithRocm works*~ ✅

### Shelved
- *flang (likely upstream problem)*
- *libclc (depends on upstream rebase)*
- *rdc* (too many errors, unsure what the problem is)

resolves #257477, resolves #255814, resolves #255345, resolves #252668, resolves #252262, resolves #243383, resolves #242885, resolves  #239621, resolves #238161, resolves #238112, resolves #238109, resolves #233556, resolves #231000, resolves #228088, resolves #259796, resolves #259910, fixes #246250

## Things done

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258328
base-commit: f7edf57b886d3f0f52a224f993bce1d0cb740232
