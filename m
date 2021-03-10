From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: 5.5.3 -> 5.6.2
Date: Wed, 10 Mar 2021 03:35:58 +0000
Message-ID: <115682.c794815463@nixpkgs.nixlore.dev>
In-Reply-To: <115682@nixpkgs.nixlore.dev>
References: <115682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115682#issuecomment-794815463
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115682` at f272c366 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- wordpress <https://gist.github.com/3beec2b9f1a105d138e12a1b689af0ea>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/web-apps/wordpress/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/web-apps/wordpress/default.nix:24:5:
```
   |
24 |     license = [ licenses.gpl2 ];
   |     ^
```
