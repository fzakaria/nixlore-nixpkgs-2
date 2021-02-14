From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl 2.1.1: Remove debug output
Date: Sun, 14 Feb 2021 18:23:54 +0000
Message-ID: <113132.c778818824@nixpkgs.nixlore.dev>
In-Reply-To: <113132@nixpkgs.nixlore.dev>
References: <113132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113132#issuecomment-778818824
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113132` at 75e514d0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sbcl_2_1_1 <https://gist.github.com/76037a1a628ca19bff39ad3616bb4952>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/sbcl/2.1.1.nix:77:3:
```
   |
77 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/sbcl/2.1.1.nix:86:3:
```
   |
86 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/sbcl/2.1.1.nix:23:3:
```
   |
23 |   patchPhase = ''
   |   ^
```
