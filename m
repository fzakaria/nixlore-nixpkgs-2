From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: ghcWithPackages needs buildHaskellPackages scope
Date: Fri, 05 May 2023 17:12:41 +0000
Message-ID: <230149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230149
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc and also ghcWithPackages (when taken from a haskell package set) are a bit weird—in the same way stdenv is: ghc is actually from buildPackages (pkgsBuildHost) wheras the main package set belongs to pkgsHostTarget. ghc (and stdenv) is included in the package set due to its special relation to the set: it is built by that ghc, so constituted by the compiler in a manner of speaking.

For ghc this works in a straightforward way: It is packaged independently from the haskell package sets and passed to make-package-set.nix to create the different sets we expose. With ghcWithPackages an error crept in, though: Since it needs to receive the haskellPackages fix point (and thus can't be instantiated before the package set), it is defined in make-package-set.nix. Here it was neglected to make sure that it also has the same scope as ghc, i.e. buildHaskellPackages/buildPackages: Otherwise the shell the wrapper scripts use to invoke ghc (originally from buildPackages) would be from pkgsHostTarget—in the cross case, the wrapper scripts would be executable by neither host nor build platform. We want them to work on the build platform, though.

Note that this creates a weird mismatch where it is hard to see which of the alternatives would be more natural: ghcWithPackages and ghcWithHoogle now use packages from the package set they are a member of, but have *-ghc and hoogle executables that are executable on the build platform. This works because ghc originates from buildPackages (as discussed) and hoogleWithPackages is taken from buildHaskellPackages. This does imply though that while set.ghcWithHoogle will be executable on the build platform, set.hoogleWithPackages will be executable on the host platform—both will use the fix point of set for the package selector function. This is maybe a confusing asymmetry, but it seems like a valid use case to cross-compile a hoogle instance. Most development tools use ghcWithHoogle (or equivalent), so that use case is covered as well in principle.

###### Description of changes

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230149
base-commit: 36226e3b93c5e7db9110392fb0242ca95c331530
