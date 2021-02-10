From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] compsize: 1.4 -> 1.5
Date: Wed, 10 Feb 2021 01:16:02 +0000
Message-ID: <112605.c776359326@nixpkgs.nixlore.dev>
In-Reply-To: <112605@nixpkgs.nixlore.dev>
References: <112605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112605#issuecomment-776359326
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112605` at 2ed94d81 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- compsize <https://gist.github.com/0c30a07e69ee0091abf3cea75cb9f5dc>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/compsize/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/compsize/default.nix:26:5:
```
   |
26 |     license     = licenses.gpl2;
   |     ^
```
