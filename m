From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zim: fix icons
Date: Sun, 07 Mar 2021 16:54:06 +0000
Message-ID: <115342.patch.e0dc425a7499@nixpkgs.nixlore.dev>
In-Reply-To: <115342@nixpkgs.nixlore.dev>
References: <115342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115342/commits/e0dc425a74996a136166ffcffe032e1ac559bd1f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zim/default.nix | 30 ++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/zim/default.nix b/pkgs/applications/office/zim/default.nix
index f34a3e806af7..f28d1517be28 100644
--- a/pkgs/applications/office/zim/default.nix
+++ b/pkgs/applications/office/zim/default.nix
@@ -1,4 +1,13 @@
-{ lib, stdenv, fetchurl, python3Packages, gtk3, gobject-introspection, wrapGAppsHook, gnome3 }:
+{ lib
+, stdenv
+, fetchurl
+, python3Packages
+, gtk3
+, pango
+, gobject-introspection
+, wrapGAppsHook
+, gnome3
+}:
 
 #
 # TODO: Declare configuration options for the following optional dependencies:
@@ -16,12 +25,25 @@ python3Packages.buildPythonApplication rec {
     sha256 = "13vhwsgv6mscgixypc0ixkgj0y7cpcm7z7wn1vmdrwp7kn8m3xgx";
   };
 
-  buildInputs = [ gtk3 gobject-introspection wrapGAppsHook gnome3.adwaita-icon-theme ];
-  propagatedBuildInputs = with python3Packages; [ pyxdg pygobject3 ];
+  buildInputs = [
+    gtk3
+    pango
+    gnome3.adwaita-icon-theme
+    gobject-introspection
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook
+  ];
 
+  # wrapGAppsHook seems to be not cross-compile ready
+  strictDeps = false;
+
+  propagatedBuildInputs = with python3Packages; [ pyxdg pygobject3 ];
 
+  dontWrapGApps = true;
   preFixup = ''
-    export makeWrapperArgs="--prefix XDG_DATA_DIRS : $out/share --argv0 $out/bin/.zim-wrapped"
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
   # RuntimeError: could not create GtkClipboard object
