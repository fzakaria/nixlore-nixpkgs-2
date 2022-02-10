From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages: restore meta.position
Date: Thu, 10 Feb 2022 01:24:22 +0000
Message-ID: <158856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158856
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Remove `lib.recursiveUpdate { ... } attrs // { ... }` logic, so that nix can determine where a derivation originates.

This should hopefully be 0 rebuilds

Before:
```
# nix 2.5
$ nix eval .#perlPackages.ModuleBuild.meta.position
"/nix/store/giwp1862ymjgq8blinx79wng0r7f15fv-source/lib/attrsets.nix:369"

# nix 2.7
$ nix eval .#perlPackages.ModuleBuild.meta.position
error: flake 'git+file:///home/jon/projects/nixpkgs' does not provide attribute 'packages.x86_64-linux.perlPackages.ModuleBuild.meta.position', 'legacyPackages.x86_64-linux.perlPackages.ModuleBuild.meta.position' or 'perlPackages.ModuleBuild.meta.position'
```
After:
```
# nix 2.5
$ nix eval .#perlPackages.ModuleBuild.meta.position
"/nix/store/lxnj1c2xdsy28f8g867waypzn1b1lzsv-source/pkgs/top-level/perl-packages.nix:13938"

# nix 2.7
$ nix eval .#perlPackages.ModuleBuild.meta.position
"/nix/store/lxnj1c2xdsy28f8g867waypzn1b1lzsv-source/pkgs/top-level/perl-packages.nix:13938"
```
Related:
- https://github.com/NixOS/nixpkgs/pull/158548#issuecomment-1033877175
- https://github.com/repology/repology-updater/pull/1225
- https://github.com/NixOS/nixpkgs/pull/158850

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158856
base-commit: 88cf48cc21617a6c818d9fbfab52a7d18ea0ab19
