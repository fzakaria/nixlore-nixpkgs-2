From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] [WIP] texlive: change TeX Live packages into attribute sets instead of lists
Date: Thu, 17 Aug 2023 19:55:09 +0000
Message-ID: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Preview of the new texlive: change TeX Live packages into attribute sets (pretending to be multi-output derivations) instead of `{ pkgs = [ ... ]; }`. **NOT FOR MERGE:** I am putting this up just to gather some feedback, and there are other minor issues in texlive that must be fixed before going with this.

The end result is considerably more ergonomic both within texlive and outside. For instance, making a package compatible with `texlive.combine` is as easy as adding a `tex` output. Choosing to add docs is done by setting `extraOutputsToInstall = [ "man" "info" "texdoc" ];`. Compiling the formats in separate derivations, saving tons of build time when simply adding some docs, becomes easier. Evaluation time goes down on my machine, especially for the smaller schemes.

Since this removes `pkgFilter`, we must discuss first the new interface for `texlive` – I am strongly in favour of something like:
```nix
texlivePackages.buildEnv { packages = ps: with ps; [ ... ]; paperSize = ...; extraOutputsToInstall = [ ... ]; ... }
texlivePackages.withPackages (ps: with ps; [ ... ])
```
with maybe `packageOverrides`, or`overridePackages`, `overrideScope` for manipulating the package set `texlivePackages` itself.
 
@veprbl @apfelkuchen6 first impressions?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/249803
base-commit: d3fc723c04ebd34da01a1f113cded8ca7eac6cff
