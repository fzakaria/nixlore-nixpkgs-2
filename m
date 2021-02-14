From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: add 2.1.1
Date: Sun, 14 Feb 2021 10:36:26 +0000
Message-ID: <113103.c778758835@nixpkgs.nixlore.dev>
In-Reply-To: <113103@nixpkgs.nixlore.dev>
References: <113103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113103#issuecomment-778758835
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113103` at a01fa027 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sbcl_2_1_1 <https://gist.github.com/2567e82ea774599a32b4ced14b953959>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/sbcl/2.1.1.nix:81:3:
```
   |
81 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/sbcl/2.1.1.nix:90:3:
```
   |
90 |   installPhase = ''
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
