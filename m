From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] haskell.compiler: use wrapper scripts over propagating
Date: Thu, 25 Nov 2021 13:16:03 +0000
Message-ID: <147361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147361
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently the C compiler and LLVM binaries used by GHC are `propagatedBuildInputs`. This has several downsides:

* If used outside of `stdenv` or `nixpkgs`, propagation is not respected and these binaries will not be in `PATH` — and GHC won't work.
* The precedence rules of propagation may cause (especially) the wrong LLVM version to leak into a build environment:
  * while bootstrapping GHC, the build->target LLVM version takes precedence over the LLVM version propagated by
    the binary GHC, causing a lot of warnings about unsupported LLVM versions to show up.
  * The LLVM version used by GHC leaks into Haskell derivations with higher precedence than one passed directly. This causes e. g. `llvm-hs` 9.0.1 to fail on `aarch64-linux` when compiling with a GHC which uses the LLVM backend and a more recent LLVM version.

TODO:

- [x] sanity checking (ideally especially on `aarch64-linux`)
- [x] applying the changes to the other GHCs
- [x] Adjust `ghcWithPackages` wrapper for the fact that LLVM only needs to be injected after explicit request now

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147361
base-commit: a6f258f49fcd1644f08b7b3677da2c5e55713291
