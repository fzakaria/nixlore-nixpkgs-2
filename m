From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhewm3: 1.5.0 -> 1.5.1
Date: Mon, 15 Mar 2021 11:33:21 +0000
Message-ID: <116403.c799347472@nixpkgs.nixlore.dev>
In-Reply-To: <116403@nixpkgs.nixlore.dev>
References: <116403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116403#issuecomment-799347472
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116403` at 398748de run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dhewm3 <https://gist.github.com/3672d4c3545b3682327869de5433bfc9>

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/games/dhewm3/default.nix:16:3:
```
   |
16 |   patchPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/dhewm3/default.nix:32:5:
```
   |
32 |     license = lib.licenses.gpl3;
   |     ^
```
