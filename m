From: =?utf-8?q?Michal_Min=C3=A1=C5=99?= <mm@michojel.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] use gobject-introspection instead of patching
Date: Wed, 31 Aug 2022 09:41:45 +0000
Message-ID: <189091.patch.3d7952549e0c@nixpkgs.nixlore.dev>
In-Reply-To: <189091@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091/commits/3d7952549e0cace8f70ef078281da13ce3f6edcd
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Michal Minář <mm@michojel.cz>
---
 .../gnome/extensions/pano/default.nix         | 44 ++++++++-----------
 .../gnome/extensions/pano/xdg_data_dirs.patch | 13 ------
 2 files changed, 18 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/desktops/gnome/extensions/pano/xdg_data_dirs.patch

diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
index 87371a305181..f77a6a889698 100644
--- a/pkgs/desktops/gnome/extensions/pano/default.nix
+++ b/pkgs/desktops/gnome/extensions/pano/default.nix
@@ -5,6 +5,7 @@
 , fetchFromGitHub
 , glib
 , gnome
+, gobject-introspection
 , gsound
 , gtk3
 , libgda
@@ -36,6 +37,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    gobject-introspection
     nodePackages.rollup
     nodePackages.yarn
   ];
@@ -61,39 +63,29 @@ stdenv.mkDerivation rec {
       yarnNix = ./yarn.nix;
     };
 
-  patches =
-    let
-      dataDirPaths = lib.concatStringsSep ":" [
-        "${atk.dev}/share/gir-1.0"
-        "${gsound}/share/gir-1.0"
-        "${gnome.gnome-shell}/share/gnome-shell"
-        "${gnome.mutter}/lib/mutter-10"
-        "${gtk3.dev}/share/gir-1.0"
-        "${libgda}/share/gir-1.0"
-        "${pango.dev}/share/gir-1.0"
-      ];
-    in
-    [
-      (substituteAll {
-        src = ./xdg_data_dirs.patch;
-        xdg_data_dirs = "${dataDirPaths}";
-      })
-    ];
-
   postPatch = ''
     substituteInPlace resources/metadata.json \
       --replace '"version": 999' '"version": ${version}'
   '';
 
-  buildPhase = ''
-    runHook preBuild
+  buildPhase =
+    let
+      dataDirPaths = super.lib.concatStringsSep ":" [
+        "${super.gnome.gnome-shell}/share/gnome-shell"
+        "${super.gnome.mutter}/lib/mutter-10"
+        "${super.libgda}/share/gir-1.0"
+      ];
+    in
+    ''
+      runHook preBuild
 
-    ln -sv "${nodeModules}/node_modules" node_modules
-    yarn --offline build
-    patch -d dist -p1 < ${girpathsPatch}
+      ln -sv "${nodeModules}/node_modules" node_modules
+      export XDG_DATA_DIRS="${dataDirPaths}:$XDG_DATA_DIRS"
+      yarn --offline build
+      patch -d dist -p1 < ${girpathsPatch}
 
-    runHook postBuild
-  '';
+      runHook postBuild
+    '';
 
   passthru = {
     extensionUuid = uuid;
diff --git a/pkgs/desktops/gnome/extensions/pano/xdg_data_dirs.patch b/pkgs/desktops/gnome/extensions/pano/xdg_data_dirs.patch
deleted file mode 100644
index 394793a8aebf..000000000000
--- a/pkgs/desktops/gnome/extensions/pano/xdg_data_dirs.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-Index: gnome-shell-pano/package.json
-===================================================================
---- gnome-shell-pano.orig/package.json
-+++ gnome-shell-pano/package.json
-@@ -7,7 +7,7 @@
-   "scripts": {
-     "build": "yarn run lock:types && yarn run build:types && yarn run build:ts && yarn run gen:locale && yarn run build:extension",
-     "clean": "yarn run clean:ts && yarn run build:types",
--    "lock:types": "rm -rf docs-lock.json && cross-env XDG_DATA_DIRS=$XDG_DATA_DIRS:/usr/share/gir-1.0:/usr/share/gnome-shell:/usr/lib/mutter-10:/usr/lib64/mutter-10 yarn run gi-ts config --lock",
-+    "lock:types": "rm -rf docs-lock.json && env XDG_DATA_DIRS=$XDG_DATA_DIRS:@xdg_data_dirs@ yarn run gi-ts config --lock",
-     "build:types": "yarn run clean:types && gi-ts generate",
-     "gen:locale": "yarn run ts-node scripts/generateLocale.ts",
-     "clean:types": "rm -rf ./@types",
