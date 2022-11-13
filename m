From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/78] flutter: Implement mkFlutter function using barebones FHS environment
Date: Sun, 13 Nov 2022 13:25:24 +0000
Message-ID: <201027.patch.e4df8739b7dc@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/e4df8739b7dc5d2b327669aa3edeff6f2be32c05
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/fhs.nix | 117 +++++++++++----------
 1 file changed, 62 insertions(+), 55 deletions(-)

diff --git a/pkgs/development/compilers/flutter/fhs.nix b/pkgs/development/compilers/flutter/fhs.nix
index 025d94665b5a..bbba89843e8d 100644
--- a/pkgs/development/compilers/flutter/fhs.nix
+++ b/pkgs/development/compilers/flutter/fhs.nix
@@ -1,71 +1,78 @@
 { lib
 , stdenv
+, callPackage
 , flutter
 , buildFHSUserEnv
 , runCommandLocal
 , supportsAndroidEmulator ? stdenv.isLinux
 }:
 
-# Wrap flutter inside an fhs user env to allow execution of binary,
-# like adb from $ANDROID_HOME or java from android-studio.
-buildFHSUserEnv {
-  name = flutter.name;
+let
+  # Wrap flutter inside an fhs user env to allow execution of binary,
+  # like adb from $ANDROID_HOME or java from android-studio.
+  self = buildFHSUserEnv {
+    name = flutter.name;
 
-  multiPkgs = pkgs: with pkgs; ([
-    # Flutter only use these certificates
-    (runCommandLocal "fedoracert" { } ''
-      mkdir -p $out/etc/pki/tls/
-      ln -s ${cacert}/etc/ssl/certs $out/etc/pki/tls/certs
-    '')
-    zlib
-  ]);
+    multiPkgs = pkgs: with pkgs; ([
+      # Flutter only use these certificates
+      (runCommandLocal "fedoracert" { } ''
+        mkdir -p $out/etc/pki/tls/
+        ln -s ${cacert}/etc/ssl/certs $out/etc/pki/tls/certs
+      '')
+      zlib
+    ]);
 
-  targetPkgs = pkgs: with pkgs; ([
-    flutter
+    targetPkgs = pkgs: with pkgs; ([
+      flutter
 
-    # General ecosystem dependencies
-    bash
-    curl
-    git
-    unzip
-    which
-    xz
+      # General ecosystem dependencies
+      bash
+      curl
+      git
+      unzip
+      which
+      xz
 
-    # flutter test requires this lib
-    libGLU
-  ] ++ lib.optional supportsAndroidEmulator [
-    # for android emulator
-    alsa-lib
-    dbus
-    expat
-    libpulseaudio
-    libuuid
-    xorg.libX11
-    xorg.libxcb
-    xorg.libXcomposite
-    xorg.libXcursor
-    xorg.libXdamage
-    xorg.libXext
-    xorg.libXfixes
-    xorg.libXi
-    xorg.libXrender
-    xorg.libXtst
-    libGL
-    nspr
-    nss
-    systemd
-  ]);
+      # flutter test requires this lib
+      libGLU
+    ] ++ lib.optional supportsAndroidEmulator [
+      # for android emulator
+      alsa-lib
+      dbus
+      expat
+      libpulseaudio
+      libuuid
+      xorg.libX11
+      xorg.libxcb
+      xorg.libXcomposite
+      xorg.libXcursor
+      xorg.libXdamage
+      xorg.libXext
+      xorg.libXfixes
+      xorg.libXi
+      xorg.libXrender
+      xorg.libXtst
+      libGL
+      nspr
+      nss
+      systemd
+    ]);
 
-  runScript = "flutter";
+    runScript = "flutter";
 
-  passthru = {
-    inherit flutter;
-  };
+    passthru = flutter.passthru // {
+      wrapped = flutter;
+      mkFlutterApp = callPackage ../../../build-support/flutter {
+        flutter = callPackage ./fhs.nix { supportsAndroidEmulator = false; };
+      };
+    };
 
-  meta = flutter.meta // {
-    longDescription = ''
-      ${flutter.meta.longDescription}
-      Wrapped in a FHS environment to improve compatibility with internal tools and tools in the ecosystem.
-    '';
+    meta = flutter.meta // {
+      longDescription = ''
+        ${flutter.meta.longDescription}
+        Wrapped in a FHS environment to improve compatibility with internal tools and tools in the ecosystem.
+      '';
+    };
   };
-}
+in
+self
