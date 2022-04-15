From: "Luke Gorrie" <luke@nuddy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: Support Mini Panel
Date: Fri, 15 Apr 2022 14:43:42 +0000
Message-ID: <168789.patch.45ed623f00bf@nixpkgs.nixlore.dev>
In-Reply-To: <168789@nixpkgs.nixlore.dev>
References: <168789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168789/commits/45ed623f00bfd214fc37f244bdfff2069b098de8
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install libDaVinciPanelAPI.so with fixed up dependencies so that the
DaVinci Resolve Mini Panel works (and hopefully related hardware too.)
---
 .../video/davinci-resolve/default.nix         | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 5a3e76ffcaf5..fce17bc1aca7 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -17,6 +17,10 @@
 , glib
 , libarchive
 , python
+, patchelf
+, libuuid
+, avahi-compat
+, libusb1
 }:
 
 let
@@ -109,15 +113,30 @@ let
         appimage-run ./DaVinci_Resolve_${version}_Linux.run -i -y -n -C $out
 
         mkdir -p $out/{configs,DolbyVision,easyDCP,Fairlight,GPUCache,logs,Media,"Resolve Disk Database",.crashreport,.license,.LUT}
+
+        tar -zf $out/share/panels/dvpanel-framework-linux-x86_64.tgz -C $out/bin -x libDaVinciPanelAPI.so
+
         runHook postInstall
       '';
 
       dontStrip = true;
 
+      extraLibPaths = lib.makeLibraryPath [
+        libuuid
+        avahi-compat
+        libusb1
+      ];
+
       postFixup = ''
+        addExtraLibPaths() {
+          local origRpath="$(patchelf --print-rpath "$1")"
+          patchelf --set-rpath "$origRpath:$out/libs:$out/bin:/usr/lib64:${extraLibPaths}" "$1"
+        }
+
         for program in $out/bin/*; do
           isELF "$program" || continue
           addOpenGLRunpath "$program"
+          addExtraLibPaths "$program"
         done
 
         for program in $out/libs/*; do
@@ -125,6 +144,7 @@ let
           if [[ "$program" != *"libcudnn_cnn_infer"* ]];then
             echo $program
             addOpenGLRunpath "$program"
+            addExtraLibPaths "$program"
           fi
         done
       '';
@@ -156,6 +176,7 @@ buildFHSUserEnv {
     libarchive
     xdg-utils # xdg-open needed to open URLs
     python
+    dbus
     # currently they want python 3.6 which is EOL
     #python3
   ];
@@ -169,6 +190,10 @@ buildFHSUserEnv {
     ''
   }";
 
+  extraBuildCommands = ''
+    cp ${davinci}/bin/libDaVinciPanelAPI.so $out/usr/lib64/
+  '';
+
   meta = with lib; {
     description = "Professional Video Editing, Color, Effects and Audio Post";
     homepage = "https://www.blackmagicdesign.com/products/davinciresolve/";
