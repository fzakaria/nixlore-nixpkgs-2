From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: 4.19.1 -> 4.19.2
Date: Mon, 01 Mar 2021 08:10:07 +0000
Message-ID: <114729.c787746739@nixpkgs.nixlore.dev>
In-Reply-To: <114729@nixpkgs.nixlore.dev>
References: <114729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114729#issuecomment-787746739
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114729` at 35e773fb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.powerline <https://gist.github.com/5ad2980535d668d322287f9a45d18518>

  20 packages built:

- autotiling <https://gist.github.com/2bff9b06ab81f37f2cdbd5b7ec5483f6>
- flashfocus <https://gist.github.com/98c49c062b77ee876d4eb7faf617c4c1>
- i3 <https://gist.github.com/f370610bf6f67df7ad11d75bf8e50ecd>
- i3-balance-workspace <https://gist.github.com/df875b033c6abf2c0ea7092cc5a154a9>
- i3-layout-manager <https://gist.github.com/2ec067fe940ce8134970ef0ad4ad875e>
- i3-resurrect <https://gist.github.com/fc17f49bac010218ef26a8581c6c451a>
- i3-wk-switch <https://gist.github.com/a5b905f928adfa447b057345623b9787>
- i3altlayout <https://gist.github.com/1bc6cbb347b9b1c09a832245a2fd146e>
- polybarFull <https://gist.github.com/b489f702dd6c424ad342856c49224215>
- powerline <https://gist.github.com/af86fa1b22068543461b2dffd22a7728> (python38Packages.powerline)
- python37Packages.i3ipc <https://gist.github.com/0f68769820ab5ac793c75c2171222517>
- python37Packages.powerline <https://gist.github.com/0c8b16433e92e1885b5a11ce9df2eba1>
- python37Packages.py3status <https://gist.github.com/fd2a8627c99153a220a586aea7894865>
- python38Packages.i3ipc <https://gist.github.com/af2ad9692b1409b0536c541949b4cdb1>
- python38Packages.py3status <https://gist.github.com/94798add5187592e3c2d741eeda4571a>
- python39Packages.i3ipc <https://gist.github.com/ad34d4017fcf9908ed8acd3330b132fd>
- python39Packages.py3status <https://gist.github.com/e609ea2ba3f5c5dfce3ac8bbc6b1dbe1>
- raiseorlaunch <https://gist.github.com/d27943be269c5218a035b582a1b3c12d>
- sway-contrib.inactive-windows-transparency <https://gist.github.com/8eee20b3880dc462dea9bb197f5b0ee4>
- xkb-switch-i3 <https://gist.github.com/f60281b5a434d80b44ba190146ec7206>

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
