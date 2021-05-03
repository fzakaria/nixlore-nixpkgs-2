From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qscintilla: 2.11.5 -> 2.11.6
Date: Mon, 03 May 2021 14:38:07 +0000
Message-ID: <121595.c831302864@nixpkgs.nixlore.dev>
In-Reply-To: <121595@nixpkgs.nixlore.dev>
References: <121595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121595#issuecomment-831302864
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121595` at 4d32fe97 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- qgis
- qgis-unwrapped

  10 packages built successfully:

- libsForQt5.qscintilla (libsForQt515.qscintilla ,plasma5Packages.qscintilla)
- libsForQt512.qscintilla
- libsForQt514.qscintilla
- openscad
- python38Packages.qscintilla-qt5
- python39Packages.qscintilla-qt5
- qscintilla
- sqliteman
- tora
- tortoisehg

--------

Result of `nixpkgs-review pr 121595` at 4d32fe97 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- octaveFull
- ovito
- qgis
- qgis-unwrapped

  10 packages built successfully:

- libsForQt5.qscintilla (libsForQt515.qscintilla ,plasma5Packages.qscintilla)
- libsForQt512.qscintilla
- libsForQt514.qscintilla
- openscad
- python38Packages.qscintilla-qt5
- python39Packages.qscintilla-qt5
- qscintilla
- sqliteman
- tora
- tortoisehg

  2 suggestions:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qscintilla/default.nix:37:3:
```
   |
37 |   enableParallelBuilding = true;
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qscintilla/default.nix:67:5:
```
   |
67 |     license = with licenses; [ gpl3 ]; # and commercial
   |     ^
```
