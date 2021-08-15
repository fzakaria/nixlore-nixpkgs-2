From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yquake2: 7.43 -> 8.00
Date: Sun, 15 Aug 2021 06:40:45 +0000
Message-ID: <133941.c899004267@nixpkgs.nixlore.dev>
In-Reply-To: <133941@nixpkgs.nixlore.dev>
References: <133941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133941#issuecomment-899004267
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133941` at 117ea327 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- yquake2
- yquake2-all-games
- yquake2-ctf
- yquake2-ground-zero
- yquake2-the-reckoning

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/quake2/yquake2/default.nix:48:5:
```
   |
48 |     installPhase = ''
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/quake2/yquake2/default.nix:61:7:
```
   |
61 |       license = licenses.gpl2;
   |       ^
```
