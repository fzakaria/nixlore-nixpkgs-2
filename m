From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.phonon-backend-vlc: 0.11.1 -> 0.11.2
Date: Mon, 08 Feb 2021 03:18:04 +0000
Message-ID: <112359.c774838264@nixpkgs.nixlore.dev>
In-Reply-To: <112359@nixpkgs.nixlore.dev>
References: <112359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112359#issuecomment-774838264
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112359` at 1bfbe393 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- libsForQt5.phonon-backend-vlc <https://gist.github.com/6a1f4472bedda4948b3fcd48283d12a0> (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc <https://gist.github.com/0412406da43cd0b09fac02bf1f6e239f>
- libsForQt514.phonon-backend-vlc <https://gist.github.com/469b9da04788250cc9a5e6a10c1e9465>
- minitube <https://gist.github.com/b9f26afc28e0254c8d65689ed8b02140>

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
