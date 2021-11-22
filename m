From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] supercollider: add plugin support; supercolliderPlugins.sc3-plugins: init at 3.11.1
Date: Mon, 22 Nov 2021 15:42:26 +0000
Message-ID: <147011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147011
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds support in the `supercollider` package for creating symlinked and self-contained plugin derivations like some other programs in nixpkgs support. I modeled this after a few such plugin package sets I found in nixpkgs, but let me know if it could be changed to better follow desired behavior or practices.

It does require patching SuperCollider to support setting the system data and plugin directories via environment variables rather than just using the values at compile-time so that plugins can be loaded from the symlinked directories similar to how they would on other operating systems which put stuff in `/usr/share/SuperCollider` and `/usr/lib/SuperCollider/plugins`.

I've added [sc3-plugins](https://github.com/supercollider/sc3-plugins) version 3.11.1 to this PR which supercedes #142626 (per https://github.com/NixOS/nixpkgs/pull/142626#issuecomment-974895312) and added a `supercollider_sc3-plugins` package alias (which can be renamed if needed) since combining just those two would be fairly common (e.g. newer versions of Sonic Pi require it -- I also plan to PR updates for Sonic Pi one once 4.0 comes out but this PR is a prereq for that).

I've also added two tests: one to make sure scsynth runs on NixOS (but it does not test behavior further than initialization) and one to make sure sclang runs and automatically loads specified plugins (by checking for the existence of `MdaPiano` from sc3-plugins).

One quick question: if I am okay to maintain the SuperCollider patch and already watch for SuperCollider updates, would you like me to add myself as a maintainer to the `supercollider` package as well?

cc: @mrmebelman as current maintainer

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### nixpkgs-review

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- foxdot (python39Packages.foxdot)
- python38Packages.foxdot
- sonic-pi
- supercollider
- supercolliderPlugins.sc3-plugins
- supercollider_sc3-plugins
- supercollider_scel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147011
base-commit: 33cf95ef36d9e2e7aec511297de9a845d6b729fe
