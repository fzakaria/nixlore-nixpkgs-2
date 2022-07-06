From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use makeWrapper
Date: Wed, 06 Jul 2022 20:16:29 +0000
Message-ID: <180387.patch.d42e429910e0@nixpkgs.nixlore.dev>
In-Reply-To: <180387@nixpkgs.nixlore.dev>
References: <180387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180387/commits/d42e429910e040a544ec9e9fb9ca6163d9ebeb41
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/faust/faust2alqt.nix | 13 +++++--------
 pkgs/applications/audio/faust/faust2jaqt.nix | 14 +++++---------
 2 files changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/audio/faust/faust2alqt.nix b/pkgs/applications/audio/faust/faust2alqt.nix
index 6bf284e5fb23..df4737623647 100644
--- a/pkgs/applications/audio/faust/faust2alqt.nix
+++ b/pkgs/applications/audio/faust/faust2alqt.nix
@@ -2,7 +2,7 @@
 , alsa-lib
 , qtbase
 , writeText
-, runtimeShell
+, makeWrapper
 }:
 
 faust.wrapWithBuildEnv rec {
@@ -18,15 +18,12 @@ faust.wrapWithBuildEnv rec {
 
   # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
   wrapBinary = writeText "wrapBinary" ''
+    source ${makeWrapper}/nix-support/setup-hook
     for p in $FILES; do
       binary=$(basename --suffix=.dsp "$p")
-      touch "$binary"-temp-wrap.sh
-      echo '#!${runtimeShell}' >> "$binary"-temp-wrap.sh
-      echo 'export QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}' >> "$binary"-temp-wrap.sh
-      echo "./."$binary"-wrapped" >> "$binary"-temp-wrap.sh
-      mv "$binary" ."$binary"-wrapped
-      mv "$binary"-temp-wrap.sh "$binary"
-      chmod +x "$binary"
+      mv $binary ."$binary"-wrapped
+      makeWrapper ./."$binary"-wrapped ."$binary"-temp  --set QT_PLUGIN_PATH "${qtbase}/${qtbase.qtPluginPrefix}"
+      mv ."$binary"-temp $binary
     done
   '';
 
diff --git a/pkgs/applications/audio/faust/faust2jaqt.nix b/pkgs/applications/audio/faust/faust2jaqt.nix
index 5a6559e2bc65..2e794ef8cd68 100644
--- a/pkgs/applications/audio/faust/faust2jaqt.nix
+++ b/pkgs/applications/audio/faust/faust2jaqt.nix
@@ -5,7 +5,7 @@
 , alsa-lib
 , which
 , writeText
-, runtimeShell
+, makeWrapper
 }:
 
 faust.wrapWithBuildEnv rec {
@@ -29,18 +29,14 @@ faust.wrapWithBuildEnv rec {
 
   # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
   wrapBinary = writeText "wrapBinary" ''
+    source ${makeWrapper}/nix-support/setup-hook
     for p in $FILES; do
       binary=$(basename --suffix=.dsp "$p")
-      touch "$binary"-temp-wrap.sh
-      echo '#!${runtimeShell}' >> "$binary"-temp-wrap.sh
-      echo 'export QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}' >> "$binary"-temp-wrap.sh
-      echo "./."$binary"-wrapped" >> "$binary"-temp-wrap.sh
-      mv "$binary" ."$binary"-wrapped
-      mv "$binary"-temp-wrap.sh "$binary"
-      chmod +x "$binary"
+      mv $binary ."$binary"-wrapped
+      makeWrapper ./."$binary"-wrapped ."$binary"-temp  --set QT_PLUGIN_PATH "${qtbase}/${qtbase.qtPluginPrefix}"
+      mv ."$binary"-temp $binary
     done
   '';
-
   # append the wrapping code to the compilation script
   preFixup = ''
     for script in "$out"/bin/*; do
