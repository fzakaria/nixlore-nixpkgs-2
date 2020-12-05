From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Zoom: the dirtiest
Date: Sat, 05 Dec 2020 14:14:26 +0000
Message-ID: <105979.patch.15037cee9089@nixpkgs.nixlore.dev>
In-Reply-To: <105979@nixpkgs.nixlore.dev>
References: <105979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105979/commits/15037cee908937fcf31d39e5c4430cc4a1e8ef70
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/zoom-us/default.nix    | 175 +++++++-----------
 .../instant-messengers/zoom-us/getbssid.patch |  13 --
 pkgs/development/libraries/icu/56.nix         |   5 +
 pkgs/top-level/all-packages.nix               |   6 +
 4 files changed, 82 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/zoom-us/getbssid.patch
 create mode 100644 pkgs/development/libraries/icu/56.nix

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 10e84f151145..7624b9b28bce 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -1,42 +1,15 @@
 { stdenv, fetchurl, mkDerivation, autoPatchelfHook, bash
-, fetchFromGitHub, wrapGAppsHook, substituteAll
+, fetchFromGitHub, wrapGAppsHook, substituteAll, addOpenGLRunpath
 # Dynamic libraries
-, dbus
-, glib
-, libGL
-, libX11
-, libXfixes
-, libuuid
-, libxcb
-, atk
-, cairo
 , dbus_tools
-, libdrm
+, glib
 , libglvnd
-, fontconfig
-, freetype
-, gtk3
-, gdk_pixbuf
-, xorg_sys_opengl
-, pango
-, wayland
-, xorg # For libXcomposite, libXext, libXrender
-, libxkbcommon
-, zlib
 , qtbase
 , qtdeclarative
-, qtgraphicaleffects
-, qtimageformats
-, qtlocation
-, qtquickcontrols2
-, qtsvg
-, qtwayland
-, qtxmlpatterns
-, quazip_qt4
-, mpg123
-, icu56
+, qtscript
+, xorg
 # Runtime
-, coreutils, iw, wirelesstools
+, coreutils, pciutils, procps, util-linux, iw, wirelesstools
 , pulseaudioSupport ? true, libpulseaudio ? null
 , alsaSupport ? stdenv.isLinux, alsaLib ? null
 }:
@@ -68,96 +41,84 @@ in mkDerivation {
 
   src = srcs.${stdenv.hostPlatform.system};
 
-  patches = [
-    (substituteAll {
-      src = ./getbssid.patch;
-      inherit iw wirelesstools coreutils;
-    })
-  ];
-
-  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook ];
+  nativeBuildInputs = [ autoPatchelfHook addOpenGLRunpath wrapGAppsHook ];
   # Let mkDerivation do it
   dontWrapGApps = true;
 
   buildInputs = [
-    dbus
-    glib
-    libGL
-    libX11
-    libXfixes
-    libuuid
-    libxcb
-    atk
-    cairo
     dbus_tools
-    libdrm
+    glib
     libglvnd
-    fontconfig
-    freetype
-    gtk3
-    gdk_pixbuf
-    xorg_sys_opengl
-    pango
-    wayland
-    xorg.libXcomposite
-    xorg.libXext
-    xorg.libXrender
-    libxkbcommon
-    zlib
     qtbase
     qtdeclarative
-    qtgraphicaleffects
-    qtimageformats
-    qtlocation
-    qtquickcontrols2
-    qtsvg
-    qtwayland
-    qtxmlpatterns
-    quazip_qt4
-    mpg123
-    icu56
+    qtscript
+    xorg.libX11
+    xorg.libxcb
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXtst
+    xorg.xcbutilimage
+    xorg.xcbutilkeysyms
   ]
     ++ stdenv.lib.optionals pulseaudioSupport [ libpulseaudio ]
     ++ stdenv.lib.optionals alsaSupport [ alsaLib ]
   ;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,share/zoom-us}
-
-    # Fixing an upstream issue maybe?
-    chmod +x libquazip.so
-    # TODO: Remove all libraries not needed and patch each only if needed
-    cp -ar ${files} $out/share/zoom-us
-
-    mkdir -p $out/share/{applications,appdata,icons}
-
-    # Desktop File
-    cp ${desktopIntegration}/us.zoom.Zoom.desktop $out/share/applications
-    substituteInPlace $out/share/applications/us.zoom.Zoom.desktop \
-        --replace "Exec=zoom" "Exec=$out/bin/zoom-us"
-
-    # Appdata
-    cp ${desktopIntegration}/us.zoom.Zoom.appdata.xml $out/share/appdata
-
-    # Icons
-    for icon_size in 64 96 128 256; do
-        path=$icon_size'x'$icon_size
-        icon=${desktopIntegration}/us.zoom.Zoom.$icon_size.png
-
-        mkdir -p $out/share/icons/hicolor/$path/apps
-        cp $icon $out/share/icons/hicolor/$path/apps/us.zoom.Zoom.png
-    done
-
-    runHook postInstall
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase =
+    let
+      files = concatStringsSep " " [
+        "*.pcm"
+        "ZoomLauncher"
+        "ringtone"
+        "sip"
+        "timezones"
+        "translations"
+        "version.txt"
+        "zoom"
+        "zopen"
+        "json"
+        "getmem.sh"
+        "getbssid.sh"
+        "Embedded.properties"
+      ];
+    in ''
+      runHook preInstall
+
+      mkdir -p $out/{bin,share/zoom-us}
+
+      cp -ar ${files} $out/share/zoom-us
+
+      # It was evident that some webcams work only with upstream's libturbojpeg.so
+      cp libturbojpeg.so $out/share/zoom-us/libturbojpeg.so
+      mkdir -p $out/share/{applications,appdata,icons}
+
+      # Desktop File
+      cp ${desktopIntegration}/us.zoom.Zoom.desktop $out/share/applications
+      substituteInPlace $out/share/applications/us.zoom.Zoom.desktop \
+          --replace "Exec=zoom" "Exec=$out/bin/zoom-us"
+
+      # Appdata
+      cp ${desktopIntegration}/us.zoom.Zoom.appdata.xml $out/share/appdata
+
+      # Icons
+      for icon_size in 64 96 128 256; do
+          path=$icon_size'x'$icon_size
+          icon=${desktopIntegration}/us.zoom.Zoom.$icon_size.png
+
+          mkdir -p $out/share/icons/hicolor/$path/apps
+          cp $icon $out/share/icons/hicolor/$path/apps/us.zoom.Zoom.png
+      done
+
+      runHook postInstall
   '';
 
   # $out/share/zoom-us isn't in auto-wrap directories list, need manual wrapping
   dontWrapQtApps = true;
 
   qtWrapperArgs = [
-    ''--prefix PATH : ${makeBinPath [ coreutils glib.dev pciutils procps qttools.dev util-linux ]}''
+    ''--prefix PATH : ${makeBinPath [ iw wirelesstools coreutils glib.dev pciutils procps util-linux ]}''
     # --run "cd ${placeholder "out"}/share/zoom-us"
     # ^^ unfortunately, breaks run arg into multiple array elements, due to
     # some bad array propagation. We'll do that in bash below
@@ -176,6 +137,12 @@ in mkDerivation {
     ln -s $out/share/zoom-us/ZoomLauncher $out/bin/zoom-us
   '';
 
+  postFixup = ''
+    for app in ZoomLauncher zopen zoom; do
+      addOpenGLRunpath $out/share/zoom-us/.$app-wrapped
+    done
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = {
diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/getbssid.patch b/pkgs/applications/networking/instant-messengers/zoom-us/getbssid.patch
deleted file mode 100644
index 5dfb14c48c57..000000000000
--- a/pkgs/applications/networking/instant-messengers/zoom-us/getbssid.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git 1/../zoom-patched-getbssid.sh 2/getbssid.sh
-index ebef9fd..2525d09 100755
---- 1/../zoom-patched-getbssid.sh
-+++ 2/getbssid.sh
-@@ -1,6 +1,6 @@
--DEVICE_LIST=`@iw@/bin/iw dev | @gawk@/bin/awk '$1=="Interface"{print $2}'`
-+DEVICE_LIST=`iw dev | awk '$1=="Interface"{print $2}'`
- for d in $DEVICE_LIST ; do
--	bssid=`@wirelesstools@/bin/iwconfig ${d} | @coreutils@/bin/sed -n 's/.*Access Point: \([0-9\:A-F]\{17\}\).*/\1/p'`
-+	bssid=`iwconfig ${d} | sed -n 's/.*Access Point: \([0-9\:A-F]\{17\}\).*/\1/p'`
- 	if [ ! -z "$bssid" ]; then
- 		echo $bssid
- 	fi
diff --git a/pkgs/development/libraries/icu/56.nix b/pkgs/development/libraries/icu/56.nix
new file mode 100644
index 000000000000..1cf753ea376b
--- /dev/null
+++ b/pkgs/development/libraries/icu/56.nix
@@ -0,0 +1,5 @@
+fetchurl:
+import ./base.nix {
+  version = "56.2";
+  sha256 = "GH+vSVEz9M/6ItYmiW5yiPQ9NC5q9euLIUob83utUaY=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a3f92d78258..d70c820d36cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13435,6 +13435,12 @@ in
 
   hyperscan = callPackage ../development/libraries/hyperscan { };
 
+  icu56 = callPackage (import ../development/libraries/icu/56.nix fetchurl) ({
+    nativeBuildRoot = buildPackages.icu56.override { buildRootOnly = true; };
+  } //
+    (stdenv.lib.optionalAttrs (stdenv.hostPlatform.isi686 && stdenv.cc.isGNU) {
+      stdenv = gcc6Stdenv; # with gcc-7: undefined reference to `__divmoddi4'
+    }));
   icu58 = callPackage (import ../development/libraries/icu/58.nix fetchurl) ({
     nativeBuildRoot = buildPackages.icu58.override { buildRootOnly = true; };
   } //
