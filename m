From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.1 -> 21.0.2
Date: Wed, 07 Apr 2021 20:57:53 +0000
Message-ID: <118753.c815258368@nixpkgs.nixlore.dev>
In-Reply-To: <118753@nixpkgs.nixlore.dev>
References: <118753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118753#issuecomment-815258368
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118753` at e3bc983d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  699 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  1 package failed to build:

- ocz-ssd-guru <https://gist.github.com/cbcdeef902a030edfb8fd1d9d152375f>

  8284 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- OSCAR
- R
- SDL
- SDL2_gfx
- SDL2_image
- ...

  38 packages built successfully:

- SDL2
- asciidoctor
- at-spi2-atk
- at-spi2-core
- atk (gnome2.atk ,gnome3.atk)
- cairo (gnome2.cairo)
- egl-wayland
- epoxy
- freeglut
- gdk-pixbuf
- gl2ps
- libsoup (gnome2.libsoup)
- pango (gnome2.pango)
- gobject-introspection (gnome3.gobject-introspection)
- gsettings-desktop-schemas (gnome3.gsettings-desktop-schemas)
- libgudev (gnome3.libgudev)
- tracker (gnome3.tracker)
- harfbuzz
- icesl
- json-glib
- lasem
- libGL
- libGLU (mesa_glu)
- libass
- libdevil
- libinput
- libmanette
- libmbim
- libnotify
- libqrtr-glib
- libva
- libwacom
- mesa
- python38Packages.dbus-python
- python38Packages.pycairo
- python38Packages.pygobject3
- softmaker-office
- tesseract4

  2 suggestions:

- warning: unused-argument

Unused argument: `enableRadv`.
Near pkgs/development/libraries/mesa/default.nix:8:3:
```
  |
8 | , enableRadv ? true
  |   ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/mesa/default.nix:147:3:
```
    |
147 |   enableParallelBuilding = true;
    |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
