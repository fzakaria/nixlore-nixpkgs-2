From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudlet: 4.9.1 -> 4.12.0
Date: Mon, 07 Jun 2021 21:34:20 +0000
Message-ID: <126121.c856278966@nixpkgs.nixlore.dev>
In-Reply-To: <126121@nixpkgs.nixlore.dev>
References: <126121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126121#issuecomment-856278966
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126121` at e9805918 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mudlet

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/mudlet/default.nix:27:3:
```
   |
27 |   installPhase =  ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/mudlet/default.nix:53:5:
```
   |
53 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/games/mudlet/default.nix:1:20:
```
  |
1 | { fetchFromGitHub, fetchpatch, lib, stdenv, wrapQtAppsHook, git, pcre, pugixml, qtbase, libsForQt5, libsecret, qtmultimedia, qttools, yajl, libzip, hunspell
  |                    ^
```
