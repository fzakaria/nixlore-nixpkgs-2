From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: follow profile updates when searching apps
Date: Tue, 30 Mar 2021 21:02:07 +0000
Message-ID: <118100.c810575401@nixpkgs.nixlore.dev>
In-Reply-To: <118100@nixpkgs.nixlore.dev>
References: <118100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118100#issuecomment-810575401
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118100` at 5fa00518 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  830 packages marked as broken and skipped:

- OVMF-CSM
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ams-lv2
- amule
- ...

  16218 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OVMF
- OVMF-secureBoot
- R
- ...

  31 packages built successfully:

- asciidoctor
- atk (gnome2.atk ,gnome3.atk)
- cairo (gnome2.cairo)
- dejavu_fonts
- desktop-file-utils
- epoxy
- fontconfig
- fontforge (fontforge-fonttools ,python38Packages.fontforge)
- gd
- gdk-pixbuf
- glib (gnome2.glib ,gnome3.glib)
- libsoup (gnome2.libsoup)
- pango (gnome2.pango)
- gobject-introspection (gnome3.gobject-introspection)
- vala (gnome3.vala ,vala_0_48)
- gts
- harfbuzz
- json-glib
- libnotify
- libqrtr-glib
- libva
- libva-minimal
- mesa
- python38Packages.pycairo
- python38Packages.pygobject3
- shared-mime-info
- spideroak
- wayland
- wayland-protocols
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

--------

Result of `nixpkgs-review pr 118100` at 5fa00518 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  735 packages marked as broken and skipped:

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

  18126 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- OVMF-CSM
- ...

  34 packages built successfully:

- asciidoctor
- atk (gnome2.atk ,gnome3.atk)
- cairo (gnome2.cairo)
- dejavu_fonts
- desktop-file-utils
- epoxy
- fontconfig
- fontforge (fontforge-fonttools ,python38Packages.fontforge)
- gd
- gdk-pixbuf
- glib (gnome2.glib ,gnome3.glib)
- gnome2.libIDL
- libsoup (gnome2.libsoup)
- pango (gnome2.pango)
- gobject-introspection (gnome3.gobject-introspection)
- gsettings-desktop-schemas (gnome3.gsettings-desktop-schemas)
- vala (gnome3.vala ,vala_0_48)
- gnomeExtensions.dynamic-panel-transparency
- gts
- harfbuzz
- json-glib
- libGL
- libqrtr-glib
- libva
- libva-minimal
- mesa
- perl532Packages.X11Protocol
- python38Packages.pycairo
- python38Packages.pygobject3
- shared-mime-info
- wayland
- wayland-protocols
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

  8 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/glib/default.nix:56:5:
```
   |
56 |     ./darwin-compilation.patch
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

gnum4 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/glib/default.nix:93:3:
```
   |
93 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

gtk-doc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/glib/default.nix:93:3:
```
   |
93 |   buildInputs = [
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/glib/default.nix:59:5:
```
   |
59 |     ./gobject_init_on_demand.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/glib/default.nix:58:5:
```
   |
58 |     ./quark_init_on_demand.patch
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/glib/default.nix:11:11:
```
   |
11 | , darwin, fetchpatch
   |           ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/glib/default.nix:62:5:
```
   |
62 |     ./schema-override-variable.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/glib/default.nix:61:5:
```
   |
61 |     ./glib-appinfo-watch.patch
   |     ^
```
