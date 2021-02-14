From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: 4.19 -> 4.19.1
Date: Sun, 14 Feb 2021 18:42:02 +0000
Message-ID: <113136.c778821860@nixpkgs.nixlore.dev>
In-Reply-To: <113136@nixpkgs.nixlore.dev>
References: <113136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113136#issuecomment-778821860
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113136` at c3f0be60 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- autotiling
- flashfocus
- i3-balance-workspace
- i3-resurrect
- i3-wk-switch
- i3altlayout
- powerline (python38Packages.powerline)
- python38Packages.i3ipc <https://gist.github.com/acfe5e313ae59cb17a57e3e932a3643e>
- python38Packages.py3status
- python39Packages.powerline
- raiseorlaunch
- sway-contrib.inactive-windows-transparency

  9 packages built:

- i3 <https://gist.github.com/1014ac4e6d2d45e3960cb1cdc840b2f0>
- i3-layout-manager <https://gist.github.com/6861a89cd192915e5da4a2429ac9d591>
- polybarFull <https://gist.github.com/e59459e76e4cc1bda1c826ac953e463e>
- python37Packages.i3ipc <https://gist.github.com/fa6f69ba8c01f3314f1d72405bdfb821>
- python37Packages.powerline <https://gist.github.com/f1f0ab2917431dba4ce1a7658a171ffe>
- python37Packages.py3status <https://gist.github.com/f3776352230f489370a19dbdc98e0bba>
- python39Packages.i3ipc <https://gist.github.com/634401b5669516da2273db7df1b4f82c>
- python39Packages.py3status <https://gist.github.com/0c1820c139dc093dc76637040ca46b8b>
- xkb-switch-i3 <https://gist.github.com/becca64d2225812aa10a3aa04dc4ba42>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/window-managers/i3/default.nix:41:3:
```
   |
41 |   checkPhase = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux")
   |   ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/window-managers/i3/default.nix:27:3:
```
   |
27 |   enableParallelBuilding = true;
   |   ^
```
