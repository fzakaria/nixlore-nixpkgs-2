From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Tue, 25 Jul 2023 19:54:20 +0000
Message-ID: <245433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Thank you to everyone who contributed code and ideas to this PR. It was a group effort.

Some notable changes that were made:

- Replaced openscenegraph fork with upstream version
  - See the diff between the fork and upstream v3.6 [here](https://github.com/OpenMW/osg/compare/3.6...openscenegraph:OpenSceneGraph:OpenSceneGraph-3.6)
- Un-hardcoded version of bullet dependency
  - The up-to-date version is >= 3.17 so I presume it's fine
- Removed a post-0.47.0 openmw patch that is already part of 0.48.0
- Switched the code source from GitHub to GitLab, since that seems to be the primary development platform
- Added some new dependencies that are now required
- Made some tweaks for Darwin that I cannot test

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Additional Notes

- Briefly tested the following binaries and confimed that they launch (on linux):
  - `openmw`
  - `openmw-cs`
  - `openmw-launcher`
- Started a new game and left the ship.

Closes #245429.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245433
base-commit: 028db4055373e227dec13d5d44132e09837a8176
