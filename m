From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flashbench: 2012-06-06 -> 2020-01-23
Date: Fri, 12 Feb 2021 12:55:38 +0000
Message-ID: <112897.c778179176@nixpkgs.nixlore.dev>
In-Reply-To: <112897@nixpkgs.nixlore.dev>
References: <112897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112897#issuecomment-778179176
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112897` at ee7a1d1b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- flashbench <https://gist.github.com/a8c22e493f5a38cf73a6718094fb8607>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/flashbench/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/flashbench/default.nix:25:5:
```
   |
25 |     license = licenses.gpl2;
   |     ^
```
