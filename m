From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: add lib.getExe' function
Date: Fri, 04 Aug 2023 12:59:25 +0000
Message-ID: <247115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247115
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
We need this function to encourage the efficiency of build artifacts. Issues with alternatives:
- Current implementation of `lib.getExe`: Throws a warning on the majority of packages due to lack of `meta.mainProgram`. I consider it useless at this point.
- ~~`"${lib.getBin pkgs.something}/bin/something`: Verbose, nobody is going to bother checking if package has `bin` output~~ (View comment below)
- `"${pkgs.something}/bin/something`: ~~In case of derivations with multiple outputs is less space efficient~~ (View comment below)

## Ideal implementation
While I do realize issues that may come up with old implementation of `lib.getExe`, I think we gain more from having it than from removing it. I think ideally we should revert the patch which adds `builtins.trace` on `lib.getExe` and encourage usage of this function

I am okay with leaving `lib.getExe` as it is right now, but for that, I'd like for `meta.mainProgram` to be a required attribute on almost all derivations

## Alternative implementation
Someone needs to go over the packages and implement `meta.mainProgram where it is appropriate

## Things done
Copied old implementation of `lib.getExe` and named it `lib.getExe'`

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247115
base-commit: 37f8d83e9e45ab94c96742ef9d0960f5039d8807
