From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cask: Fix shebang of cask executable
Date: Sat, 15 May 2021 18:45:30 +0000
Message-ID: <123134.c841707280@nixpkgs.nixlore.dev>
In-Reply-To: <123134@nixpkgs.nixlore.dev>
References: <123134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123134#issuecomment-841707280
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123134` at f259c5f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cask

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/cask/default.nix:1:16:
```
  |
1 | { lib, stdenv, fetchurl, python3, emacs }:
  |                ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/cask/default.nix:20:3:
```
   |
20 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/cask/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
