From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Dirty thing to zoom-us
Date: Sat, 05 Dec 2020 14:14:25 +0000
Message-ID: <105979.patch.b294fb10a066@nixpkgs.nixlore.dev>
In-Reply-To: <105979@nixpkgs.nixlore.dev>
References: <105979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105979/commits/b294fb10a066961e7a4145327ecaabd0d1336e6e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/zoom-us/default.nix    | 141 ++++++++++++------
 .../instant-messengers/zoom-us/getbssid.patch |  13 ++
 pkgs/top-level/all-packages.nix               |   3 +-
 3 files changed, 111 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/zoom-us/getbssid.patch

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 524384aebaca..10e84f151145 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -1,12 +1,42 @@
 { stdenv, fetchurl, mkDerivation, autoPatchelfHook, bash
-, fetchFromGitHub, wrapGAppsHook
+, fetchFromGitHub, wrapGAppsHook, substituteAll
 # Dynamic libraries
-, dbus, glib, libGL, libX11, libXfixes, libuuid, libxcb, qtbase, qtdeclarative
-, qtgraphicaleffects, qtimageformats, qtlocation, qtquickcontrols
-, qtquickcontrols2, qtscript, qtsvg , qttools, qtwayland, qtwebchannel
-, qtwebengine
+, dbus
+, glib
+, libGL
+, libX11
+, libXfixes
+, libuuid
+, libxcb
+, atk
+, cairo
+, dbus_tools
+, libdrm
+, libglvnd
+, fontconfig
+, freetype
+, gtk3
+, gdk_pixbuf
+, xorg_sys_opengl
+, pango
+, wayland
+, xorg # For libXcomposite, libXext, libXrender
+, libxkbcommon
+, zlib
+, qtbase
+, qtdeclarative
+, qtgraphicaleffects
+, qtimageformats
+, qtlocation
+, qtquickcontrols2
+, qtsvg
+, qtwayland
+, qtxmlpatterns
+, quazip_qt4
+, mpg123
+, icu56
 # Runtime
-, coreutils, faac, pciutils, procps, util-linux
+, coreutils, iw, wirelesstools
 , pulseaudioSupport ? true, libpulseaudio ? null
 , alsaSupport ? stdenv.isLinux, alsaLib ? null
 }:
@@ -14,7 +44,7 @@
 assert pulseaudioSupport -> libpulseaudio != null;
 
 let
-  inherit (stdenv.lib) concatStringsSep makeBinPath optional;
+  inherit (stdenv.lib) concatStringsSep makeBinPath;
 
   version = "5.4.57450.1220";
   srcs = {
@@ -38,50 +68,69 @@ in mkDerivation {
 
   src = srcs.${stdenv.hostPlatform.system};
 
+  patches = [
+    (substituteAll {
+      src = ./getbssid.patch;
+      inherit iw wirelesstools coreutils;
+    })
+  ];
+
   nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook ];
   # Let mkDerivation do it
   dontWrapGApps = true;
 
   buildInputs = [
-    dbus glib libGL libX11 libXfixes libuuid libxcb faac qtbase
-    qtdeclarative qtgraphicaleffects qtlocation qtquickcontrols qtquickcontrols2
-    qtscript qtwebchannel qtwebengine qtimageformats qtsvg qttools qtwayland
-  ];
-
-  runtimeDependencies = optional pulseaudioSupport libpulseaudio
-    ++ optional alsaSupport alsaLib;
-
-  installPhase =
-    let
-      files = concatStringsSep " " [
-        "*.pcm"
-        "*.png"
-        "ZoomLauncher"
-        "config-dump.sh"
-        "timezones"
-        "translations"
-        "version.txt"
-        "zoom"
-        "zoom.sh"
-        "zopen"
-      ];
-    in ''
-      runHook preInstall
-
-      mkdir -p $out/{bin,share/zoom-us}
+    dbus
+    glib
+    libGL
+    libX11
+    libXfixes
+    libuuid
+    libxcb
+    atk
+    cairo
+    dbus_tools
+    libdrm
+    libglvnd
+    fontconfig
+    freetype
+    gtk3
+    gdk_pixbuf
+    xorg_sys_opengl
+    pango
+    wayland
+    xorg.libXcomposite
+    xorg.libXext
+    xorg.libXrender
+    libxkbcommon
+    zlib
+    qtbase
+    qtdeclarative
+    qtgraphicaleffects
+    qtimageformats
+    qtlocation
+    qtquickcontrols2
+    qtsvg
+    qtwayland
+    qtxmlpatterns
+    quazip_qt4
+    mpg123
+    icu56
+  ]
+    ++ stdenv.lib.optionals pulseaudioSupport [ libpulseaudio ]
+    ++ stdenv.lib.optionals alsaSupport [ alsaLib ]
+  ;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share/zoom-us}
+
+    # Fixing an upstream issue maybe?
+    chmod +x libquazip.so
+    # TODO: Remove all libraries not needed and patch each only if needed
+    cp -ar ${files} $out/share/zoom-us
 
-      cp -ar ${files} $out/share/zoom-us
-
-      # TODO Patch this somehow; tries to dlopen './libturbojpeg.so' from cwd
-      cp libturbojpeg.so $out/share/zoom-us/libturbojpeg.so
-
-      # Again, requires faac with a nonstandard filename.
-      ln -s $(readlink -e "${faac}/lib/libfaac.so") $out/share/zoom-us/libfaac1.so
-
-      runHook postInstall
-    '';
-
-  postInstall = ''
     mkdir -p $out/share/{applications,appdata,icons}
 
     # Desktop File
@@ -100,6 +149,8 @@ in mkDerivation {
         mkdir -p $out/share/icons/hicolor/$path/apps
         cp $icon $out/share/icons/hicolor/$path/apps/us.zoom.Zoom.png
     done
+
+    runHook postInstall
   '';
 
   # $out/share/zoom-us isn't in auto-wrap directories list, need manual wrapping
diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/getbssid.patch b/pkgs/applications/networking/instant-messengers/zoom-us/getbssid.patch
new file mode 100644
index 000000000000..5dfb14c48c57
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/getbssid.patch
@@ -0,0 +1,13 @@
+diff --git 1/../zoom-patched-getbssid.sh 2/getbssid.sh
+index ebef9fd..2525d09 100755
+--- 1/../zoom-patched-getbssid.sh
++++ 2/getbssid.sh
+@@ -1,6 +1,6 @@
+-DEVICE_LIST=`@iw@/bin/iw dev | @gawk@/bin/awk '$1=="Interface"{print $2}'`
++DEVICE_LIST=`iw dev | awk '$1=="Interface"{print $2}'`
+ for d in $DEVICE_LIST ; do
+-	bssid=`@wirelesstools@/bin/iwconfig ${d} | @coreutils@/bin/sed -n 's/.*Access Point: \([0-9\:A-F]\{17\}\).*/\1/p'`
++	bssid=`iwconfig ${d} | sed -n 's/.*Access Point: \([0-9\:A-F]\{17\}\).*/\1/p'`
+ 	if [ ! -z "$bssid" ]; then
+ 		echo $bssid
+ 	fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6264e48b284..8a3f92d78258 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25100,7 +25100,8 @@ in
 
   zombietrackergps = libsForQt5.callPackage ../applications/gis/zombietrackergps { };
 
-  zoom-us = libsForQt5.callPackage ../applications/networking/instant-messengers/zoom-us { };
+  # Upstream's `.so` files in the tarball end with `5.12.9` so we conclude they compile it upstream with qt512
+  zoom-us = libsForQt512.callPackage ../applications/networking/instant-messengers/zoom-us { };
 
   zotero = callPackage ../applications/office/zotero { };
 
