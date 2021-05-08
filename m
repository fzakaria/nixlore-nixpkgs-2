From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.interval: 4.1.0 -> 4.1.1
Date: Sat, 08 May 2021 17:10:18 +0000
Message-ID: <122214.c835432636@nixpkgs.nixlore.dev>
In-Reply-To: <122214@nixpkgs.nixlore.dev>
References: <122214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122214#issuecomment-835432636
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122214` at 1f10ba25 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- coqPackages.interval

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/build-support/coq/default.nix:107:3:
```
    |
107 |   installPhase = "./remake install";
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/build-support/coq/default.nix:106:3:
```
    |
106 |   buildPhase = "./remake -j$NIX_BUILD_CORES";
    |   ^
```
- warning: unused-argument

Unused argument: `mathcomp`.
Near pkgs/development/coq-modules/interval/default.nix:2:27:
```
  |
2 | , coq, coquelicot, flocq, mathcomp
  |                           ^
```
