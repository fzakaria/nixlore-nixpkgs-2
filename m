From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: Fix udev rules with hardcoded /bin/chmod
Date: Sat, 05 Jun 2021 11:57:00 +0000
Message-ID: <125781.c855229449@nixpkgs.nixlore.dev>
In-Reply-To: <125781@nixpkgs.nixlore.dev>
References: <125781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125781#issuecomment-855229449
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125781` at 77386925 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openrgb

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/openrgb/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/openrgb/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/misc/openrgb/default.nix:33:3:
```
   |
33 |   enableParallelBuilding = true;
   |   ^
```
