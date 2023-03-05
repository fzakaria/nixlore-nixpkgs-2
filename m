From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[staging]_ffmpeg:_ffmpeg=5F4_=E2=86=92_ffmpeg?= =?utf-8?q?=5F5?=
Date: Sun, 05 Mar 2023 23:29:45 +0000
Message-ID: <218309.c1455243701@nixpkgs.nixlore.dev>
In-Reply-To: <218309@nixpkgs.nixlore.dev>
References: <218309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218309#issuecomment-1455243701
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume all the meta.broken changes are related to ffmpeg?

Likely broken before this change:

```
    Found while changing ffmpeg from 4 to 5; these all depend on ffmpeg either
    directly or transitively.

 pkgs/applications/blockchains/bitcoin-unlimited/default.nix | 2 +-
 pkgs/applications/blockchains/dogecoin/default.nix          | 1 +
 pkgs/applications/blockchains/pivx/default.nix              | 2 +-
 pkgs/applications/gis/zombietrackergps/default.nix          | 1 +
 pkgs/applications/graphics/fluxus/default.nix               | 1 +
 pkgs/applications/graphics/gnome-decoder/default.nix        | 1 +
 pkgs/applications/terminal-emulators/syncterm/default.nix   | 3 ++-
 pkgs/applications/video/rtabmap/default.nix                 | 1 +
 pkgs/desktops/gnome/extensions/EasyScreenCast/default.nix   | 2 +-
 pkgs/development/libraries/openhmd/default.nix              | 1 +
 pkgs/development/python-modules/apache-beam/default.nix     | 1 +
 pkgs/development/python-modules/pims/default.nix            | 1 +
 pkgs/development/python-modules/pydevd/default.nix          | 1 +
 pkgs/development/python-modules/python-efl/default.nix      | 1 +
 pkgs/development/python-modules/spectral-cube/default.nix   | 2 +-
 pkgs/development/python-modules/sunpy/default.nix           | 1 +
 pkgs/development/python-modules/wxPython/4.0.nix            | 1 +
 pkgs/development/python-modules/wxPython/4.1.nix            | 1 +
 pkgs/development/tools/shadered/default.nix                 | 1 +
 pkgs/games/openclonk/default.nix                            | 1 +
 pkgs/games/spring/default.nix                               | 1 +
```

 - bitcoin-unlimited: broken since 2023-01-14 / last build 2022-12-30
   https://hydra.nixos.org/build/210662522
 - dogecoin: broken since 2023-01-14 / last build 2023-01-07
   https://hydra.nixos.org/build/210775530
 - pivx: broken since 2020-12-11 / last build 2020-12-06
   https://hydra.nixos.org/build/210831321
 - zombietrackergps: broken since 2023-02-13 / last build 2023-02-12
   https://hydra.nixos.org/build/211324850
 - fluxus: broken since 2023-02-13 / last build 2023-02-06
   https://hydra.nixos.org/build/211234819
 - etc
