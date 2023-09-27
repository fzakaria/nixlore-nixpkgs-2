From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] turso-cli: 0.82.0 -> 0.85.3
Date: Wed, 27 Sep 2023 10:15:17 +0000
Message-ID: <257627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257627
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

### Version change

Turso CLI doesn't include a changelog, but the commits since the version here are there:
https://github.com/tursodatabase/turso-cli/compare/v0.82.0...v0.85.3

The major changes are:
- Support for database groups, allowing hundreds of isolated databases in a single location.
- Data branching.
- Point in time recovery.

### Other changes

- Added the build tag "prod" to mirror their release builds and not include development code
- Added a `preBuild` step to inform the build which version is being built (would be generated from the git tag)
  Previously `turso --version` would show `turso version dev`.  
  Now it shows `turso version v0.85.1 (nix build)`. I added the `(nix build)` at the end to avoid confusion with their distributed binaries.
- Added `meta.mainProgram` to allow `nix run nixpkgs#turso-cli` to work

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257627
base-commit: 88c5afe1535bc94ee275432ac5fcf50dd6579581
