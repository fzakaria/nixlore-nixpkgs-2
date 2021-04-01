From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland: fix build on non-Linux
Date: Thu, 01 Apr 2021 20:34:08 +0000
Message-ID: <118276.c812156182@nixpkgs.nixlore.dev>
In-Reply-To: <118276@nixpkgs.nixlore.dev>
References: <118276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118276#issuecomment-812156182
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118276` at 12d70812 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  622 packages marked as broken and skipped:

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

- sm64ex <https://gist.github.com/7056618adca2ab60ac9d97416d8b2a8d>

  8251 packages skipped due to time constraints:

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

  37 packages built successfully:

- SDL2
- asciidoctor
- at-spi2-atk
- at-spi2-core
- atk (gnome2.atk ,gnome3.atk)
- cairo (gnome2.cairo)
- egl-wayland
- epoxy
- gdk-pixbuf
- libsoup (gnome2.libsoup)
- pango (gnome2.pango)
- gobject-introspection (gnome3.gobject-introspection)
- gsettings-desktop-schemas (gnome3.gsettings-desktop-schemas)
- libgudev (gnome3.libgudev)
- tracker (gnome3.tracker)
- harfbuzz
- json-glib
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
- libva-minimal
- libwacom
- mesa
- python38Packages.dbus-python
- python38Packages.pycairo
- python38Packages.pygobject3
- python39Packages.pycairo
- vulkan-loader
- wayland
- wayland-protocols

  5 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/wayland/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook-xsl-nons is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/wayland/default.nix:80:3:
```
   |
80 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook_xml_dtd_42 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/wayland/default.nix:80:3:
```
   |
80 |   buildInputs = [
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/wayland/default.nix:43:5:
```
   |
43 |     (substituteAll {
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook_xml_dtd_45 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/wayland/default.nix:80:3:
```
   |
80 |   buildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
