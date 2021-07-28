From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/package-management: replace name with pname&version
Date: Wed, 28 Jul 2021 08:56:32 +0000
Message-ID: <131718.c888137612@nixpkgs.nixlore.dev>
In-Reply-To: <131718@nixpkgs.nixlore.dev>
References: <131718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131718#issuecomment-888137612
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131718` at 915e337f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- checkinstall

  7 packages built successfully:

- DisnixWebService
- disnix
- disnixos
- dydisnix
- dysnomia
- nix-serve
- opkg-utils

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/package-management/nix-serve/default.nix:32:3:
```
   |
32 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/tools/package-management/nix-serve/default.nix:46:5:
```
   |
46 |     license = licenses.lgpl21;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/package-management/opkg-utils/default.nix:21:5:
```
   |
21 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 131718` at eb48ac90 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- checkinstall

  7 packages built successfully:

- DisnixWebService
- disnix
- disnixos
- dydisnix
- dysnomia
- nix-serve
- opkg-utils
