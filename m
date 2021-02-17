From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.22.4 -> 0.22.5
Date: Wed, 17 Feb 2021 10:06:41 +0000
Message-ID: <113385.c780446441@nixpkgs.nixlore.dev>
In-Reply-To: <113385@nixpkgs.nixlore.dev>
References: <113385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113385#issuecomment-780446441
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113385` at 9b4fa5a5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- mpd <https://gist.github.com/91b876d1e31c33bd11b6778628cfbdde>
- mpd-small <https://gist.github.com/70e933ec97e2ac697956ce5f428bc1dc>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/mpd/default.nix:176:9:
```
    |
176 |         license     = licenses.gpl2;
    |         ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/servers/mpd/default.nix:152:7:
```
    |
152 |       enableParallelBuilding = true;
    |       ^
```
