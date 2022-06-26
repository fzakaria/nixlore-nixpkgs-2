From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmind: 8-update8 -> 8update9, use jre8, extract icon from jar
Date: Sun, 26 Jun 2022 17:39:49 +0000
Message-ID: <179224.patch.30bba23296a4@nixpkgs.nixlore.dev>
In-Reply-To: <179224@nixpkgs.nixlore.dev>
References: <179224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179224/commits/30bba23296a4880cb4cbeffa0cd1d2c29b0385ec
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmind/default.nix | 62 +++++++++++++++---------
 1 file changed, 40 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/misc/xmind/default.nix b/pkgs/applications/misc/xmind/default.nix
index 17134dcd3892..d64801c7d3bc 100644
--- a/pkgs/applications/misc/xmind/default.nix
+++ b/pkgs/applications/misc/xmind/default.nix
@@ -1,25 +1,31 @@
-{ stdenv, lib, fetchzip, fetchurl, gtk2, jre, libXtst, makeWrapper, makeDesktopItem, runtimeShell }:
+{ lib,
+  stdenv,
+  fetchzip,
+  gtk2,
+  jre8,
+  libXtst,
+  copyDesktopItems,
+  makeWrapper,
+  makeDesktopItem,
+  runtimeShell,
+  unzip,
+}:
 
 stdenv.mkDerivation rec {
   pname = "xmind";
-  version = "8-update8";
+  version = "8-update9";
 
   src = fetchzip {
     url = "https://xmind.net/xmind/downloads/${pname}-${version}-linux.zip";
     stripRoot = false;
-    sha256 = "1p68z0b4brgiyybz190alqv716ncql49vsksm41y90mcjd8s4jhn";
-  };
-
-  srcIcon = fetchurl {
-    url = "https://aur.archlinux.org/cgit/aur.git/plain/xmind.png?h=xmind";
-    sha256 = "0jxq2fiq69q9ly0m6hx2qfybqad22sl42ciw636071khpqgc885f";
+    sha256 = "sha256-l2nEqdQtM3DtLC0b7VpdePH8PcW9YEsGS1YQH8f5C7Q=";
   };
 
   preferLocalBuild = true;
 
   patches = [ ./java-env-config-fixes.patch ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ copyDesktopItems makeWrapper unzip ];
 
   dontBuild = true;
   dontPatchELF = true;
@@ -27,27 +33,37 @@ stdenv.mkDerivation rec {
 
   libPath = lib.makeLibraryPath [ gtk2 libXtst ];
 
-  desktopItem = makeDesktopItem {
-    name = "XMind";
-    exec = "XMind";
-    icon = "xmind";
-    desktopName = "XMind";
-    comment = meta.description;
-    categories = [ "Office" ];
-    mimeTypes = [ "application/xmind" "x-scheme-handler/xmind" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "XMind";
+      exec = "XMind";
+      icon = "xmind";
+      desktopName = "XMind";
+      comment = meta.description;
+      categories = [ "Office" ];
+      mimeTypes = [ "application/xmind" "x-scheme-handler/xmind" ];
+    })
+  ];
 
   installPhase = let
     targetDir = if stdenv.hostPlatform.system == "i686-linux"
       then "XMind_i386"
       else "XMind_amd64";
   in ''
-    mkdir -p $out/{bin,libexec/configuration/,share/{applications/,fonts/,icons/hicolor/scalable/apps/}}
+    runHook preInstall
+
+    mkdir -p $out/{bin,libexec/configuration,share/fonts}
     cp -r ${targetDir}/{configuration,p2,XMind{,.ini}} $out/libexec
     cp -r {plugins,features} $out/libexec/
     cp -r fonts $out/share/fonts/
-    cp "${desktopItem}/share/applications/XMind.desktop" $out/share/applications/XMind.desktop
-    cp ${srcIcon} $out/share/icons/hicolor/scalable/apps/xmind.png
+
+    for size in 16 32 48 64 128 256; do
+      cathy=$(find plugins -name "org.xmind.cathy_*.jar" | head)
+      out_dir=$out/share/icons/hicolor/"$size"x"$size"
+      mkdir -p $out_dir
+      unzip -j $cathy icons/xmind.$size.png -d $out_dir
+      mv $out_dir/xmind.$size.png $out_dir/xmind.png
+    done
 
     patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
       $out/libexec/XMind
@@ -67,7 +83,9 @@ stdenv.mkDerivation rec {
     EOF
     chmod +x $out/bin/XMind
 
-    ln -s ${jre} $out/libexec/jre
+    ln -s ${jre8} $out/libexec/jre
+
+    runHook postInstall
   '';
 
   meta = with lib; {
