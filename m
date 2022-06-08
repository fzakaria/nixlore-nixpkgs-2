From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] Apply recommended changes
Date: Wed, 08 Jun 2022 17:52:10 +0000
Message-ID: <176932.patch.eb1363be6eea@nixpkgs.nixlore.dev>
In-Reply-To: <176932@nixpkgs.nixlore.dev>
References: <176932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176932/commits/eb1363be6eeae71a7c342873a9135f0a3e18451f
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Move `nativeBuildInputs` before `propagatedNativeBuildInputs`
* Move all scripts but `scripts/build-styles.sh` back to `postPatch` phase
* Remove explicit `meson`, `wrapGAppsHook` imports from top-level
  package attribute
---
 .../misc/polychromatic/default.nix             | 18 ++++++++++--------
 pkgs/top-level/all-packages.nix                |  4 +---
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index 8d2908f62e28..f27902a8aac7 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -34,7 +34,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-H++kQ3Fxw56avEsSE1ctu5p0s50s0eQ+jL5zXS3AA94=";
   };
 
-  preConfigure = ''
+  postPatch = ''
     patchShebangs scripts
 
     substituteInPlace scripts/build-styles.sh \
@@ -42,7 +42,9 @@ python3Packages.buildPythonApplication rec {
       --replace '$(which sass 2>/dev/null)' '${sassc}/bin/sass'
 
     substituteInPlace pylib/common.py --replace "/usr/share/polychromatic" "$out/share/polychromatic"
+  '';
 
+  preConfigure = ''
     scripts/build-styles.sh
   '';
 
@@ -71,13 +73,6 @@ python3Packages.buildPythonApplication rec {
     libappindicator-gtk3
   ];
 
-  propagatedNativeBuildInputs = [
-    gobject-introspection
-    gtk3
-    gdk-pixbuf
-    imagemagick
-  ];
-
   nativeBuildInputs = with python3Packages; [
     pyqt5
     desktop-file-utils
@@ -88,6 +83,13 @@ python3Packages.buildPythonApplication rec {
     sassc
   ];
 
+  propagatedNativeBuildInputs = [
+    gobject-introspection
+    gtk3
+    gdk-pixbuf
+    imagemagick
+  ];
+
   makeWrapperArgs = [
     "\${qtWrapperArgs[@]}"
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed514c13bf5c..1d6f9d9e673a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24729,9 +24729,7 @@ with pkgs;
 
   poly = callPackage ../data/fonts/poly { };
 
-  polychromatic = libsForQt5.callPackage ../applications/misc/polychromatic {
-    inherit (pkgs) meson wrapGAppsHook;
-  };
+  polychromatic = libsForQt5.callPackage ../applications/misc/polychromatic { };
 
   polytopes_db = callPackage ../data/misc/polytopes_db { };
 
