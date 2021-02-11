From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ezquake: 3.2.2 -> 3.2.3
Date: Thu, 11 Feb 2021 16:24:30 +0000
Message-ID: <112788.c777617615@nixpkgs.nixlore.dev>
In-Reply-To: <112788@nixpkgs.nixlore.dev>
References: <112788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112788#issuecomment-777617615
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112788` at c6a27a1a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ezquake <https://gist.github.com/4805991a16d3f8de32c0d409268550ea>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/ezquake/default.nix:21:3:
```
   |
21 |   installPhase = with lib; let
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/ezquake/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
