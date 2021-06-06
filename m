From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] terra: Update, CUDA support, and LLVM split-outputs fix
Date: Sun, 06 Jun 2021 03:12:39 +0000
Message-ID: <125896.c855329617@nixpkgs.nixlore.dev>
In-Reply-To: <125896@nixpkgs.nixlore.dev>
References: <125896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125896#issuecomment-855329617
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125896` at 0a44bbbb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- terra

  3 suggestions:

- warning: unused-argument

Unused argument: `breakpointHook`.
Near pkgs/development/compilers/terra/default.nix:2:16:
```
  |
2 | , symlinkJoin, breakpointHook, cudaPackages, enableCUDA ? false }:
  |                ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/compilers/terra/default.nix:44:3:
```
   |
44 |   enableParallelBuilding = true;
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/terra/default.nix:71:3:
```
   |
71 |   installPhase = ''
   |   ^
```
