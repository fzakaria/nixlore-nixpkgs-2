From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/78] flutter: Use RPATH and CFLAGS to remove Linux desktop compilation and runtime FHS dependency
Date: Sun, 13 Nov 2022 13:25:21 +0000
Message-ID: <201027.patch.c6b044c10152@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/c6b044c101523efbe699373fdf449fdd60390cf4
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/flutter/flutter.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 680ea6d94888..c8fc23492bac 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -116,9 +116,6 @@ let
 
   # Wrap flutter inside an fhs user env to allow execution of binary,
   # like adb from $ANDROID_HOME or java from android-studio.
-  #
-  # Also provide libraries at hardcoded locations for Linux desktop target
-  # compilation and execution.
   fhsEnv = buildFHSUserEnv {
     name = "${drvName}-fhs-env";
     multiPkgs = pkgs:
@@ -129,9 +126,6 @@ let
           ln -s ${cacert}/etc/ssl/certs $out/etc/pki/tls/certs
         '')
         zlib
-      ] ++ pkgs.lib.lists.optionals supportsLinuxDesktop [
-        xorg.libX11.dev
-        xorg.xorgproto
       ]);
     targetPkgs = pkgs:
       with pkgs; ([
@@ -167,9 +161,6 @@ let
         nss
         systemd
       ]);
-    profile = ''
-      export PKG_CONFIG_PATH="$PKG_CONFIG_PATH:/usr/share/pkgconfig"
-    '';
   };
 
 in
@@ -233,7 +224,8 @@ runCommandLocal drvName
             clang
           ])} \
         --prefix PKG_CONFIG_PATH : "$PKG_CONFIG_PATH_FOR_TARGET" \
-        --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath (lib.lists.optionals supportsLinuxDesktop [
+        --prefix CXXFLAGS "''\t" '${lib.optionalString supportsLinuxDesktop "-isystem ${libX11.dev}/include -isystem ${xorgproto}/include"}' \
+        --prefix LDFLAGS "''\t" '${lib.optionalString supportsLinuxDesktop "-rpath ${lib.makeLibraryPath [
             atk
             cairo
             gdk-pixbuf
@@ -243,7 +235,12 @@ runCommandLocal drvName
             libepoxy
             pango
             libX11
-          ])} \
+          ]}"}' \
+        --suffix LD_LIBRARY_PATH : '${lib.optionalString supportsLinuxDesktop (lib.makeLibraryPath [
+            # The prebuilt flutter_linux_gtk library shipped in the Flutter SDK does not have an appropriate RUNPATH.
+            # Its dependencies must be added here.
+            libepoxy
+          ])}' \
         --add-flags --no-version-check
 
     makeWrapper ${fhsEnv}/bin/${drvName}-fhs-env $out/bin/${pname} \
