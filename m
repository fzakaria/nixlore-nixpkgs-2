From: "Yuu Yin" <yuu@anche.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] davinci-resolve: add missing dependencies to 18.1.4
Date: Mon, 04 Sep 2023 07:03:45 +0000
Message-ID: <253230.patch.55c9d71a9153@nixpkgs.nixlore.dev>
In-Reply-To: <253230@nixpkgs.nixlore.dev>
References: <253230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253230/commits/55c9d71a9153573d591102a63d999ad60b6c07cb
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added dependencies according with given Salman Abuhaimed's gist.
Resorted dependencies alphabetically.

References:
- https://github.com/NixOS/nixpkgs/issues/238026#issuecomment-1597664788
- https://gist.github.com/BKSalman/53dc4a4bd3eb3989f88ce25b66d82853

Co-authored-by: Salman Abuhaimed <85521119+BKSalman@users.noreply.github.com>
(cherry picked from commit e0d25a052885fe5e3dc31b8e9212ba967b5c2260)
---
 .../video/davinci-resolve/default.nix         | 67 ++++++++++++-------
 1 file changed, 43 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index fe196812c52cc..459208f411cc1 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -18,7 +18,7 @@
 , glib
 , libarchive
 , libxcrypt
-, python311
+, python3
 , aprutil
 , makeDesktopItem
 , copyDesktopItems
@@ -31,10 +31,10 @@ let
       version = "18.1.4";
 
       nativeBuildInputs = [
-        unzip
         (appimage-run.override { buildFHSEnv = buildFHSEnvChroot; } )
         addOpenGLRunpath
         copyDesktopItems
+        unzip
       ];
 
       # Pretty sure, there are missing dependencies ...
@@ -166,34 +166,53 @@ in
 buildFHSEnv {
   name = "davinci-resolve";
   targetPkgs = pkgs: with pkgs; [
-    librsvg
-    libGLU
-    libGL
-    dbus
-    xorg.libICE
-    xorg.libSM
-    xorg.libXxf86vm
-    xorg.libxcb
-    udev
-    opencl-headers
     alsa-lib
-    xorg.libX11
-    xorg.libXext
-    expat
-    zlib
-    libuuid
+    aprutil
     bzip2
-    libtool
-    ocl-icd
+    davinci
+    dbus
+    expat
+    fontconfig
+    freetype
     glib
+    libGL
+    libGLU
     libarchive
+    libcap
+    librsvg
+    libtool
+    libuuid
     libxcrypt # provides libcrypt.so.1
+    libxkbcommon
+    nspr
+    ocl-icd
+    opencl-headers
+    python3
+    python3.pkgs.numpy
+    udev
     xdg-utils # xdg-open needed to open URLs
-    # python2
-    # currently they want python 3.6 which is EOL
-    python311
-    python311.pkgs.numpy
-    aprutil
+    xorg.libICE
+    xorg.libSM
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXinerama
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXtst
+    xorg.libXxf86vm
+    xorg.libxcb
+    xorg.xcbutil
+    xorg.xcbutilimage
+    xorg.xcbutilkeysyms
+    xorg.xcbutilrenderutil
+    xorg.xcbutilwm
+    xorg.xkeyboardconfig
+    zlib
   ];
 
   runScript = "${bash}/bin/bash ${
