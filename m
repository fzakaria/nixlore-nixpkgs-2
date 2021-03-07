From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Sun, 07 Mar 2021 16:13:51 +0000
Message-ID: <115339.c792303337@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#issuecomment-792303337
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115339` at 86f31bb6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- isabelle
- tlaps

  2 packages built:

- naproche <https://gist.github.com/f23983dfa100f5b5123a0489ae924e67>
- polyml <https://gist.github.com/249a07dc6115065fbcab113f4350fb44>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/polyml/default.nix:21:3:
```
   |
21 |   buildPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/polyml/default.nix:39:5:
```
   |
39 |     license = licenses.lgpl21;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/compilers/polyml/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, gmp, libffi }:
  |                                 ^
```
--------

Result of `nixpkgs-review pr 115339` at 86f31bb6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- isabelle <https://gist.github.com/2de72211ab61960f4bb5b1df1333ffa2>
- tlaps <https://gist.github.com/16bd10257ace5c126f630c590d32b12c>

  3 packages built:

- hol <https://gist.github.com/91e87335a0dbfe7f6d3ae4c230dc1219>
- naproche <https://gist.github.com/1c9454e33ff87ecf4355b1701ff0f173>
- polyml <https://gist.github.com/118dc83295199cd29c04ec79aa98ac81>

  5 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/science/logic/isabelle/default.nix:85:3:
```
   |
85 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/polyml/default.nix:21:3:
```
   |
21 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/logic/isabelle/default.nix:90:3:
```
   |
90 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/polyml/default.nix:39:5:
```
   |
39 |     license = licenses.lgpl21;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/compilers/polyml/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, gmp, libffi }:
  |                                 ^
```
