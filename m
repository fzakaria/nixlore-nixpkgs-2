From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: fix CUDA 11 build
Date: Wed, 10 Feb 2021 10:24:16 +0000
Message-ID: <112636.c776606449@nixpkgs.nixlore.dev>
In-Reply-To: <112636@nixpkgs.nixlore.dev>
References: <112636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112636#issuecomment-776606449
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112636` at 83b36341 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.pytorchWithCuda

  3 packages failed to build:

- magma <https://gist.github.com/b4a91821e4e0dfed548c58fcf26512e6>
- python37Packages.pytorchWithCuda
- python38Packages.pytorchWithCuda

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/science/math/magma/default.nix:64:3:
```
   |
64 |   installPhase = ''
   |   ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/science/math/magma/default.nix:60:3:
```
   |
60 |   enableParallelBuilding=true;
   |   ^
```
