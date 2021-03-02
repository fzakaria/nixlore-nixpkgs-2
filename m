From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librepcb: fix use of wrapQtApp
Date: Tue, 02 Mar 2021 22:00:21 +0000
Message-ID: <114891.c789250356@nixpkgs.nixlore.dev>
In-Reply-To: <114891@nixpkgs.nixlore.dev>
References: <114891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114891#issuecomment-789250356
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114891` at ca328cdc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- librepcb <https://gist.github.com/d7f5fea1d3baf1cb0f9241b229a26b55>

  3 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/science/electronics/librepcb/default.nix:31:3:
```
   |
31 |   patchPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/electronics/librepcb/default.nix:40:5:
```
   |
40 |     license     = licenses.gpl3;
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/science/electronics/librepcb/default.nix:21:3:
```
   |
21 |   enableParallelBuilding = true;
   |   ^
```
