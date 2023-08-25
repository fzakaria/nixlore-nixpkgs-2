From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Fri, 25 Aug 2023 05:50:09 +0000
Message-ID: <251299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to see an example of the problem this PR solves, cherry pick just the "stdenv: cross: insert no-op stages" commit and `nix-instantiate . -A pkgsCross.<anything>`.

## Motivation

This removes one of the last obstacles to unifying our native and cross bootstraps, which will allow to eliminate all the `libcCrossChooser` and simply reuse the relevant stages from `pkgs/stdenv/linux/default.nix` instead.

## Description of changes

The native stdenv bootstrap (e.g. `pkgs/stdenv/linux/default.nix`)    is very elegantly structured as a sequence of arbitrarily-many    stages.  This makes it easy to refactor and modularize and reuse,    because if a stage gets too complicated we can just split it up into    two separate sequential stages.  We can also insert optional stages.

Unfortunately we can't do the same thing with cross-compiled    stdenvs, because `adjacentPackages` includes the hardwired    assumption that there are exactly two stages after the end of the    native bootstrap stage sequence:

- The `(build==host)!=target` stage
- The `build!=(host==target)` stage

This PR eliminates that assumption.

Instead of resolving things    like `pkgsBuildHost` to `prevStage`, we instead *search backwards*    for the most recent stage which creates packages on our    buildPlatform and for our hostPlatform.

This PR should not affect eval.

Note that `pkgsTargetTarget`, which becomes `targetPackages` still    has hardwired assumptions.  I think setting `pkgsTargetTarget` to    `nextStage` is just flat-out wrong for every stage except the "main"    stage (the `build!=(host==target)` stage), but I fear that there may    be code that relies on the particular way that it is wrong.  It    looks like `pkgsTargetTarget` and `targetPackages` exist exclusively    in order to provide access to the `postStage` hack; I intend to    submit a separate PR that `throw`s if it is used in any other way,    to see what breaks.

## Things done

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/251299
base-commit: befc3fcefba55d591c08d4978c98f20ca3a38815
