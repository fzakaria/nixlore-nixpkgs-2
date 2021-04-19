From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.angr: 9.0.6281 -> 9.0.6790 and dependencies
Date: Mon, 19 Apr 2021 20:33:00 +0000
Message-ID: <119894.c822766180@nixpkgs.nixlore.dev>
In-Reply-To: <119894@nixpkgs.nixlore.dev>
References: <119894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119894#issuecomment-822766180
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119894` at 7ce92f76 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python38Packages.ailment
- python38Packages.angr
- python38Packages.cle
- python38Packages.pyvex
- python39Packages.ailment
- python39Packages.angr
- python39Packages.cle
- python39Packages.pyvex

  4 packages built successfully:

- python38Packages.archinfo
- python38Packages.claripy
- python39Packages.archinfo
- python39Packages.claripy

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ailment/default.nix:27:0:
```
   |
27 |     description = "The angr Intermediate Language";
   | ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/python-modules/angr/default.nix:21:3:
```
   |
21 | , pkgs
   |   ^
```
--------

Result of `nixpkgs-review pr 119894` at 7ce92f76 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.angr <https://gist.github.com/a1ae09da3bdea3e9122efbcc4d0fde34>
- python38Packages.cle <https://gist.github.com/e18ad0976587241c5e83ef107a1f8143>
- python39Packages.angr <https://gist.github.com/cc6070d21d3ad73b78ce836b100fb83b>
- python39Packages.cle <https://gist.github.com/a452f7ee60c7b7398d2032fc8c018c45>

  8 packages built successfully:

- python38Packages.ailment
- python38Packages.archinfo
- python38Packages.claripy
- python38Packages.pyvex
- python39Packages.ailment
- python39Packages.archinfo
- python39Packages.claripy
- python39Packages.pyvex

  3 suggestions:

- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/python-modules/angr/default.nix:21:3:
```
   |
21 | , pkgs
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'CC=gcc' doesn't match anything in file 'pyvex_c/Makefile'
Near pkgs/development/python-modules/pyvex/default.nix:40:0:
```
   |
40 |     description = "Python interface to libVEX and VEX IR";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ailment/default.nix:27:0:
```
   |
27 |     description = "The angr Intermediate Language";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
