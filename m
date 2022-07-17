From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Sun, 17 Jul 2022 08:54:57 +0000
Message-ID: <181819.patch.b307f3c3772c@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819/commits/b307f3c3772c917299b98b0acc61522647c4fb6a
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drop libhandy, override libadwaita and add a few missing libs
---
 pkgs/applications/misc/bottles/default.nix | 40 +++++++++++++++++-----
 1 file changed, 31 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
index 343fbb7bc97a..fe56d49da2b2 100644
--- a/pkgs/applications/misc/bottles/default.nix
+++ b/pkgs/applications/misc/bottles/default.nix
@@ -1,10 +1,10 @@
-{ lib, fetchFromGitHub, gitUpdater
+{ lib, fetchFromGitHub, fetchFromGitLab, gitUpdater
 , meson, ninja, pkg-config, wrapGAppsHook
-, desktop-file-utils, gsettings-desktop-schemas, libnotify, libhandy, webkitgtk
+, desktop-file-utils, gsettings-desktop-schemas, libadwaita, libnotify, webkitgtk
 , python3Packages, gettext
-, appstream-glib, gdk-pixbuf, glib, gobject-introspection, gspell, gtk3, gtksourceview4, gnome
+, appstream-glib, gdk-pixbuf, glib, gobject-introspection, gspell, gtk4, gtksourceview5, gnome
 , steam, xdg-utils, pciutils, cabextract
-, freetype, p7zip, gamemode, mangohud
+, freetype, p7zip, gamemode, mangohud, xdpyinfo, imagemagick
 , wine
 , bottlesExtraLibraries ? pkgs: [ ] # extra packages to add to steam.run multiPkgs
 , bottlesExtraPkgs ? pkgs: [ ] # extra packages to add to steam.run targetPkgs
@@ -18,16 +18,27 @@ let
     extraPkgs = pkgs: [ ]
       ++ bottlesExtraPkgs pkgs;
   }).run;
+  # require libadwaita >= 1.2 see https://github.com/bottlesdevs/Bottles/wiki/Packaging
+  libadwaita-git = libadwaita.overrideAttrs (oldAttrs: rec {
+    version = "1.2.alpha";
+    src = fetchFromGitLab {
+      domain = "gitlab.gnome.org";
+      owner = "GNOME";
+      repo = "libadwaita";
+      rev = version;
+      hash = "sha256-JMxUeIOUPp9k5pImQqWLVkQ2GHaKvopvg6ol9pvA+Bk=";
+    };
+  });
 in
 python3Packages.buildPythonApplication rec {
   pname = "bottles";
-  version = "2022.5.28-trento-3";
+  version = "2022.7.28-brescia-2";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = pname;
     rev = version;
-    sha256 = "sha256-KIDLRqDLFTsVAczRpTchnUtKJfVHqbYzf8MhIR5UdYY=";
+    sha256 = "sha256-fg0i0fVbUWieksBv4k4ujLzyHyM6UShwRt7fN/KunJg=";
   };
 
   postPatch = ''
@@ -56,9 +67,9 @@ python3Packages.buildPythonApplication rec {
     gobject-introspection
     gsettings-desktop-schemas
     gspell
-    gtk3
-    gtksourceview4
-    libhandy
+    gtk4
+    gtksourceview5
+    libadwaita-git
     libnotify
     webkitgtk
     gnome.adwaita-icon-theme
@@ -76,7 +87,17 @@ python3Packages.buildPythonApplication rec {
     liblarch
     patool
     markdown
+    icoextract
+    fvs
+    pefile
+    urllib3
+    chardet
+    certifi
+    idna
+    pillow
+    orjson
   ] ++ [
+    imagemagick
     steam-run
     xdg-utils
     pciutils
@@ -86,6 +107,7 @@ python3Packages.buildPythonApplication rec {
     p7zip
     gamemode # programs.gamemode.enable
     mangohud
+    xdpyinfo
   ];
 
   format = "other";
