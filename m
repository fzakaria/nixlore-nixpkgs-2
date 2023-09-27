From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] glasgow: fix on Darwin and non-NixOS Linux
Date: Wed, 27 Sep 2023 09:08:42 +0000
Message-ID: <257615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257615
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

1. Attempts to fix Glasgow check phase on Darwin (AArch64/x86_64).

Failure log: https://hydra.nixos.org/build/236090691/nixlog/1

Setting HOME=/tmp should make `appdirs.user_cache_dir("GlasgowEmbedded", appauthor=False)` in `software/glasgow/target/hardware.py` return `/tmp/Library/Application Support` (via appdirs).

Haven't tested on Darwin as I don't have access to a machine with it, deferring to CI on this one.

2. Fixes runtime issue on non-NixOS Linux.

Failure log (Fedora + Nix):
```
q3k@xxx ~/Software/nixpkgs $ result/bin/glasgow list
Traceback (most recent call last):
  File "/nix/store/975r0wf3x8mgx5sh0vxf04ci0rdpifb9-glasgow-unstable-2023-09-20/bin/.glasgow-wrapped", line 6, in <module>
    from glasgow.cli import main
  File "/nix/store/975r0wf3x8mgx5sh0vxf04ci0rdpifb9-glasgow-unstable-2023-09-20/lib/python3.10/site-packages/glasgow/cli.py", line 25, in <module>
    from .support.plugin import PluginRequirementsUnmet
  File "/nix/store/975r0wf3x8mgx5sh0vxf04ci0rdpifb9-glasgow-unstable-2023-09-20/lib/python3.10/site-packages/glasgow/support/plugin.py", line 2, in <module>
    import packaging.requirements
ModuleNotFoundError: No module named 'packaging'
```
Ideally we would add a regression test for this, but I wasn't able to replicate this within checkPhase.

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257615
base-commit: 611efd46a7247164b9c66983df02107345c5d21b
