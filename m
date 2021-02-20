From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gscan2pdf: 2.9.1 -> 2.11.1
Date: Sat, 20 Feb 2021 15:28:02 +0000
Message-ID: <113732.c782698535@nixpkgs.nixlore.dev>
In-Reply-To: <113732@nixpkgs.nixlore.dev>
References: <113732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113732#issuecomment-782698535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113732` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

51 packages built:

- fbmenugen
- gcstar
- gscan2pdf
- pcsctools
- perl530Packages.CairoGObject
- perl530Packages.Glib
- perl530Packages.GlibObjectIntrospection
- perl530Packages.Gnome2
- perl530Packages.Gnome2Canvas
- perl530Packages.Gnome2VFS
- perl530Packages.Gnome2Wnck
- perl530Packages.GooCanvas
- perl530Packages.GooCanvas2
- perl530Packages.GraphicsTIFF
- perl530Packages.Gtk2
- perl530Packages.Gtk2AppIndicator
- perl530Packages.Gtk2GladeXML
- perl530Packages.Gtk2ImageView
- perl530Packages.Gtk2TrayIcon
- perl530Packages.Gtk2Unique
- perl530Packages.Gtk3
- perl530Packages.Gtk3ImageView
- perl530Packages.Gtk3SimpleList
- perl530Packages.ImagePNGLibpng
- perl530Packages.PDFBuilder
- perl530Packages.Pango
- perl532Packages.CairoGObject
- perl532Packages.Glib
- perl532Packages.GlibObjectIntrospection
- perl532Packages.Gnome2
- perl532Packages.Gnome2Canvas
- perl532Packages.Gnome2VFS
- perl532Packages.Gnome2Wnck
- perl532Packages.GooCanvas
- perl532Packages.GooCanvas2
- perl532Packages.GraphicsTIFF
- perl532Packages.Gtk2
- perl532Packages.Gtk2AppIndicator
- perl532Packages.Gtk2GladeXML
- perl532Packages.Gtk2ImageView
- perl532Packages.Gtk2TrayIcon
- perl532Packages.Gtk2Unique
- perl532Packages.Gtk3
- perl532Packages.Gtk3ImageView
- perl532Packages.Gtk3SimpleList
- perl532Packages.ImagePNGLibpng
- perl532Packages.PDFBuilder
- perl532Packages.Pango
- remotebox
- shutter
- yarssr

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gcstar:

perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/gcstar/default.nix:20:3:
```
   |
20 |   buildInputs = with perlPackages; [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

pcsctools:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/security/pcsctools/default.nix:34:5:
```
   |
34 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/security/pcsctools/default.nix:15:3:
```
   |
15 |   buildInputs = [ udev dbus perlPackages.perl pcsclite ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

remotebox:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/virtualization/remotebox/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/remotebox/default.nix:12:3:
```
   |
12 |   buildInputs = with perlPackages; [ perl Glib Gtk2 Pango SOAPLite ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/remotebox/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

shutter:

perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/graphics/shutter/default.nix:25:3:
```
   |
25 |   buildInputs = [ perlPackages.perl procps gdk-pixbuf librsvg ] ++ perlModules;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/shutter/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

yarssr:

`gpl1` is a deprecated license, check if project uses `gpl1Plus` or `gpl1Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/yarssr/default.nix:60:5:
```
   |
60 |     license = licenses.gpl1;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/yarssr/default.nix:41:3:
```
   |
41 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
