From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: 1.17.0 -> 1.18.0
Date: Tue, 09 Mar 2021 10:09:17 +0000
Message-ID: <115499.c793660218@nixpkgs.nixlore.dev>
In-Reply-To: <115499@nixpkgs.nixlore.dev>
References: <115499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115499#issuecomment-793660218
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115499` at 10a3daee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- qbs <https://gist.github.com/59a28969e758d36a8a7e880f8e47b2ec>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/build-managers/qbs/default.nix:28:5:
```
   |
28 |     license = licenses.lgpl3;
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/tools/build-managers/qbs/default.nix:23:3:
```
   |
23 |   enableParallelBuilding = true;
   |   ^
```
