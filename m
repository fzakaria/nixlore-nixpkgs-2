From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rhythmbox daap support
Date: Sat, 10 Jul 2021 09:22:20 +0000
Message-ID: <129819.c877604249@nixpkgs.nixlore.dev>
In-Reply-To: <129819@nixpkgs.nixlore.dev>
References: <129819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129819#issuecomment-877604249
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129819` at 56ea61d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- rhythmbox (gnome.rhythmbox)
- libdmapsharing

--------

Result of `nixpkgs-review pr 129819` at 56ea61d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- rhythmbox (gnome.rhythmbox)
- libdmapsharing

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/libdmapsharing/default.nix:86:3:
```
   |
86 |   checkPhase = ":";
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/rhythmbox/default.nix:68:5:
```
   |
68 |     license = licenses.gpl2;
   |     ^
```
