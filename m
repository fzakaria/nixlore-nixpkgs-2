From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.interval: 4.1.1 -> 4.3.0
Date: Thu, 29 Jul 2021 13:54:02 +0000
Message-ID: <131818.c889164073@nixpkgs.nixlore.dev>
In-Reply-To: <131818@nixpkgs.nixlore.dev>
References: <131818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131818#issuecomment-889164073
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131818` at 13a7fc72 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- coqPackages.interval

  2 suggestions:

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
