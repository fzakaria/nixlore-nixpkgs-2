From: "Max Hausch" <github@hausch.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-themes-extra: Make gtk2 dependency optional
Date: Sun, 19 Dec 2021 10:30:50 +0000
Message-ID: <151290.patch.a79b3d9aae62@nixpkgs.nixlore.dev>
In-Reply-To: <151290@nixpkgs.nixlore.dev>
References: <151290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151290/commits/a79b3d9aae621581c254248afcbf48581b2149c5
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/gnome-themes-extra/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-themes-extra/default.nix b/pkgs/desktops/gnome/core/gnome-themes-extra/default.nix
index 53f775833a8f..de93468857d8 100644
--- a/pkgs/desktops/gnome/core/gnome-themes-extra/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-themes-extra/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl, intltool, gtk3, gnome, librsvg, pkg-config, pango, atk, gtk2
-, gdk-pixbuf, hicolor-icon-theme }:
+, gdk-pixbuf, hicolor-icon-theme
+, withGtk2 ? true }:
 
 let
   pname = "gnome-themes-extra";
@@ -19,11 +20,14 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config intltool ];
-  buildInputs = [ gtk3 librsvg pango atk gtk2 gdk-pixbuf ];
+  buildInputs = [ gtk3 librsvg pango atk gdk-pixbuf ]
+    ++ lib.optional withGtk2 gtk2;
   propagatedBuildInputs = [ gnome.adwaita-icon-theme hicolor-icon-theme ];
 
   dontDropIconThemeCache = true;
 
+  configureFlags = lib.optional (!withGtk2) "--disable-gtk2-engine";
+
   postInstall = ''
     gtk-update-icon-cache "$out"/share/icons/HighContrast
   '';
