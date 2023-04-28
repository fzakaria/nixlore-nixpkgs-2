From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Fri, 28 Apr 2023 16:16:44 +0000
Message-ID: <228752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The goal of this PR is to make it possible to go through the [official tutorial][tut] with the nixpkgs distribution of `minizinc`.  This doesn't work at the moment because we ship `minizinc` without any solvers enabled by default.

[tut]: https://www.minizinc.org/doc-2.7.3/en/modelling.html

This PR enables the `gecode` and `cbc` solvers.  This matches the official distribution which also ships with them enabled.  We also add tests to make sure we don't break things in the future.

This solves some of the complaints in #104409.

Changes:
  - Add the `gecode.msc` configuration per the [upstream docs][docs-gecode].  This is what enables the `gecode` external solver.  Note that this is completely separate from adding `gecode` as a build dependency (see below).
  - Add `cbc` (and `zlib`) as build dependencies per [upstream docs][docs-cbc] to enable the built-in `cbc` solver.
  - Add `gecode` (and `mpfr`) as build dependencies to enable some internal optimizations per [upstream docs][docs-gecode].  This isn't strictly required for this PR, but we're adding a runtime dependency on `gecode` anyway, so we might as well add the build-time dep as well and get the optimizations.
  - Add package tests to exercise the `gecode` and `cbc` solvers using examples from the [tutorial][tut].  These will make sure the config file we're adding doesn't go out of date and that cmake doesn't silently drop the `cbc` dep.

[docs-gecode]: https://www.minizinc.org/doc-2.7.3/en/installation_detailed_linux.html#gecode
[docs-cbc]: https://www.minizinc.org/doc-2.7.3/en/installation_detailed_linux.html#coin-or-cbc

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228752
base-commit: 71ea710656d76c6d6fe4e4dd11d79ba8392e902e
