From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.phpstorm: 2021.1 -> 2021.1.1
Date: Wed, 21 Apr 2021 13:57:11 +0000
Message-ID: <120063.c824082570@nixpkgs.nixlore.dev>
In-Reply-To: <120063@nixpkgs.nixlore.dev>
References: <120063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120063#issuecomment-824082570
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120063` at 4b949f94 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jetbrains.phpstorm <https://gist.github.com/4ad44ec0dff14138c2b3eafdbf7759c6>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120063` at 4b949f94 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jetbrains.phpstorm

  5 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/editors/jetbrains/common.nix:39:3:
```
   |
39 |   patchPhase = lib.optionalString (!stdenv.isDarwin) ''
   |   ^
```
- warning: unused-argument

Unused argument: `libxml2`.
Near pkgs/applications/editors/jetbrains/default.nix:2:15:
```
  |
2 | , jdk, cmake, libxml2, zlib, python3, ncurses5
  |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/jetbrains/common.nix:64:3:
```
   |
64 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `glib`.
Near pkgs/applications/editors/jetbrains/default.nix:5:3:
```
  |
5 | , glib
  |   ^
```
- warning: unused-argument

Unused argument: `ncurses5`.
Near pkgs/applications/editors/jetbrains/default.nix:2:39:
```
  |
2 | , jdk, cmake, libxml2, zlib, python3, ncurses5
  |                                       ^
```
