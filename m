From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.37.8 -> 0.37.9
Date: Mon, 15 Feb 2021 04:47:06 +0000
Message-ID: <113174.c778934605@nixpkgs.nixlore.dev>
In-Reply-To: <113174@nixpkgs.nixlore.dev>
References: <113174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113174#issuecomment-778934605
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113174` at 00b1f4ae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- metabase <https://gist.github.com/4910aae575208d190e4d72a0e9a3c4db>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/metabase/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/metabase/default.nix:23:5:
```
   |
23 |     license     = licenses.agpl3;
   |     ^
```
