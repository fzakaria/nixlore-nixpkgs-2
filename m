From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-powder-toy: 96.0.348 -> 96.1.349
Date: Mon, 19 Jul 2021 11:28:24 +0000
Message-ID: <130626.c882473394@nixpkgs.nixlore.dev>
In-Reply-To: <130626@nixpkgs.nixlore.dev>
References: <130626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130626#issuecomment-882473394
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130626` at 950ecb9c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- the-powder-toy

  2 suggestions:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/games/the-powder-toy/default.nix:25:3:
```
   |
25 |   enableParallelBuilding = true;
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/the-powder-toy/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
