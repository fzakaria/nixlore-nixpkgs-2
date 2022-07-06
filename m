From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] WIP: upgrade faust from qt4 to qt5
Date: Wed, 06 Jul 2022 20:16:27 +0000
Message-ID: <180387.patch.5129a31b9050@nixpkgs.nixlore.dev>
In-Reply-To: <180387@nixpkgs.nixlore.dev>
References: <180387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180387/commits/5129a31b9050fa35eff54c2eaa59e8edffa4f1a5
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/faust/faust2alqt.nix | 30 ++++++++++++++++++--
 pkgs/applications/audio/faust/faust2jaqt.nix | 30 ++++++++++++++++++--
 pkgs/top-level/all-packages.nix              |  4 +--
 3 files changed, 56 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/faust/faust2alqt.nix b/pkgs/applications/audio/faust/faust2alqt.nix
index 111d1c9e5574..f4f4af6fa43f 100644
--- a/pkgs/applications/audio/faust/faust2alqt.nix
+++ b/pkgs/applications/audio/faust/faust2alqt.nix
@@ -1,15 +1,39 @@
 { faust
 , alsa-lib
-, qt4
+, qtbase
+, writeText
 }:
 
-faust.wrapWithBuildEnv {
+faust.wrapWithBuildEnv rec {
 
   baseName = "faust2alqt";
 
   propagatedBuildInputs = [
     alsa-lib
-    qt4
+    qtbase
   ];
 
+  dontWrapQtApps = true;
+
+  # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
+  wrapBinary = writeText "wrapBinary" ''
+    for p in $FILES; do
+      binary=$(basename --suffix=.dsp "$p")
+      touch "$binary"-temp-wrap.sh
+      echo '#!/usr/bin/env bash' >> "$binary"-temp-wrap.sh
+      echo 'export QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}' >> "$binary"-temp-wrap.sh
+      echo "./."$binary"-wrapped" >> "$binary"-temp-wrap.sh
+      mv "$binary" ."$binary"-wrapped
+      mv "$binary"-temp-wrap.sh "$binary"
+      chmod +x "$binary"
+    done
+  '';
+
+  # append the wrapping code to the compilation script
+  preFixup = ''
+    for script in "$out"/bin/*; do
+      echo $script
+      cat ${wrapBinary} >> $script
+    done
+  '';
 }
diff --git a/pkgs/applications/audio/faust/faust2jaqt.nix b/pkgs/applications/audio/faust/faust2jaqt.nix
index 6bebd97ddd24..b80e8d94a582 100644
--- a/pkgs/applications/audio/faust/faust2jaqt.nix
+++ b/pkgs/applications/audio/faust/faust2jaqt.nix
@@ -1,12 +1,13 @@
 { faust
 , jack2
-, qt4
+, qtbase
 , libsndfile
 , alsa-lib
 , which
+, writeText
 }:
 
-faust.wrapWithBuildEnv {
+faust.wrapWithBuildEnv rec {
 
   baseName = "faust2jaqt";
 
@@ -17,10 +18,33 @@ faust.wrapWithBuildEnv {
 
   propagatedBuildInputs = [
     jack2
-    qt4
+    qtbase
     libsndfile
     alsa-lib
     which
   ];
 
+  dontWrapQtApps = true;
+
+  # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
+  wrapBinary = writeText "wrapBinary" ''
+    for p in $FILES; do
+      binary=$(basename --suffix=.dsp "$p")
+      touch "$binary"-temp-wrap.sh
+      echo '#!/usr/bin/env bash' >> "$binary"-temp-wrap.sh
+      echo 'export QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}' >> "$binary"-temp-wrap.sh
+      echo "./."$binary"-wrapped" >> "$binary"-temp-wrap.sh
+      mv "$binary" ."$binary"-wrapped
+      mv "$binary"-temp-wrap.sh "$binary"
+      chmod +x "$binary"
+    done
+  '';
+
+  # append the wrapping code to the compilation script
+  preFixup = ''
+    for script in "$out"/bin/*; do
+      echo $script
+      cat ${wrapBinary} >> $script
+    done
+  '';
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 709f99978211..7b64c1c7fd9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34433,7 +34433,7 @@ with pkgs;
     llvm = llvm_10;
   };
 
-  faust2alqt = callPackage ../applications/audio/faust/faust2alqt.nix { };
+  faust2alqt = libsForQt5.callPackage ../applications/audio/faust/faust2alqt.nix { };
 
   faust2alsa = callPackage ../applications/audio/faust/faust2alsa.nix { };
 
@@ -34445,7 +34445,7 @@ with pkgs;
 
   faust2jackrust = callPackage ../applications/audio/faust/faust2jackrust.nix { };
 
-  faust2jaqt = callPackage ../applications/audio/faust/faust2jaqt.nix { };
+  faust2jaqt = libsForQt5.callPackage ../applications/audio/faust/faust2jaqt.nix { };
 
   faust2ladspa = callPackage ../applications/audio/faust/faust2ladspa.nix { };
 
