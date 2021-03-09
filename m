From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32flash: 0.5 -> 0.6
Date: Tue, 09 Mar 2021 18:11:32 +0000
Message-ID: <115569.c794252915@nixpkgs.nixlore.dev>
In-Reply-To: <115569@nixpkgs.nixlore.dev>
References: <115569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115569#issuecomment-794252915
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115569` at 365fad75 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- stm32flash <https://gist.github.com/0ec98fa9712418183bae24c0aceaed88>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/stm32flash/default.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/stm32flash/default.nix:22:5:
```
   |
22 |     license = lib.licenses.gpl2;
   |     ^
```
