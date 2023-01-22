From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] haskellPackages: reflect changed libdir location for hadrian built GHCs
Date: Sun, 22 Jan 2023 13:27:11 +0000
Message-ID: <212107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212107
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

With hadrian ghc's libdir will be `$out/lib/${targetPrefix}ghc-${version}/lib` instead of `$out/lib/${targetPrefix}ghc-${version}`. This is *relatively* inconsequential for us, since we assemble our package dbs manually in most cases and we thus can register libraries located anywhere.

However, for `ghcWithPackages` we symlink our libraries into the same location as the package db shipped with GHC and run `ghc-pkg recache`. For this to work, the installation location of the libraries need to mirror GHC's libdir. This is what this PR does.

To facilitate this, `haskellPackages.mkDerivation` has been refactored a bit. It is best to review these commit by commit. If everything is done correctly, this PR should cause zero rebuilds.

Fixes #211608. cc @locallycompact for testing.

- [x] `haskellPackages` no rebuilds
- [x] `pkgsCross.aarch64-multiplatform.haskellPackages` no rebuilds
- [x] `ghcHEAD` `withPackages`
- [x] `ghc8102Binary` musl `withPackages`
- [x] `ghc8107Binary` musl `withPackages`
- [x] `ghc924Binary` musl `withPackages`
- [x] `ghcHEAD` ordinary package compilation
- [x] no rebuilds haskellPackages x86_64-darwin
- [x] no rebuilds pkgsStatic.haskellPackages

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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212107
base-commit: 1da3736c6964feab2714e0f6f32e47d1a523a9b1
