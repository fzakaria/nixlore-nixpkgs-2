From: "GRBurst" <GRBurst@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] small enhancements according to review
Date: Thu, 23 Sep 2021 16:38:45 +0000
Message-ID: <139193.patch.c3a65628794a@nixpkgs.nixlore.dev>
In-Reply-To: <139193@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193/commits/c3a65628794ab745a3282d19a1eb533f79003d6a
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: GRBurst <GRBurst@protonmail.com>
---
 pkgs/games/runescape-launcher/default.nix | 103 ++++++++++++++++++++
 pkgs/games/runescape3/default.nix         | 109 ----------------------
 pkgs/top-level/all-packages.nix           |   2 +-
 3 files changed, 104 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/games/runescape-launcher/default.nix
 delete mode 100644 pkgs/games/runescape3/default.nix

diff --git a/pkgs/games/runescape-launcher/default.nix b/pkgs/games/runescape-launcher/default.nix
new file mode 100644
index 000000000000..3a0a0718cf1a
--- /dev/null
+++ b/pkgs/games/runescape-launcher/default.nix
@@ -0,0 +1,103 @@
+{ stdenv, lib, buildFHSUserEnv, dpkg, glibc, gcc-unwrapped, autoPatchelfHook, fetchurl, wrapGAppsHook
+, gnome2, xorg
+, libSM, libXxf86vm, libX11, glib, pango, cairo, gtk2-x11, zlib, openssl
+, libpulseaudio
+, SDL2, xorg_sys_opengl, libGL
+}:
+let
+
+  runescape = stdenv.mkDerivation rec {
+    version = "2.2.9";
+    pname = "runescape-launcher";
+
+    src = fetchurl {
+      url = "https://content.runescape.com/downloads/ubuntu/pool/non-free/r/${pname}/${pname}_${version}_amd64.deb";
+      sha256 = "0r5v1pwh0aas31b1d3pkrc8lqmqz9b4fml2b4kxmg5xzp677h271";
+    };
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      wrapGAppsHook
+      dpkg
+    ];
+
+    buildInputs = [
+      glibc
+      gcc-unwrapped
+      libSM
+      libXxf86vm
+      libX11
+      glib
+      pango
+      cairo
+      gtk2-x11
+      zlib
+      openssl
+    ];
+
+    runtimeDependencies = [
+      libpulseaudio
+      libGL
+      SDL2
+      xorg_sys_opengl
+      openssl
+      zlib
+    ];
+
+    dontUnpack = true;
+
+    preBuild = ''
+      export DH_VERBOSE=1
+    '';
+
+    envVarsWithXmodifiers = ''
+      export MESA_GLSL_CACHE_DIR=~/Jagex
+      export GDK_SCALE=2
+      unset XMODIFIERS
+    '';
+
+    installPhase = ''
+      mkdir -p $out/bin $out/share
+      dpkg -x $src $out
+
+      patchShebangs $out/usr/bin/runescape-launcher
+      substituteInPlace $out/usr/bin/runescape-launcher \
+        --replace "unset XMODIFIERS" "$envVarsWithXmodifiers" \
+        --replace "/usr/share/games/runescape-launcher/runescape" "$out/share/games/runescape-launcher/runescape"
+
+      cp -r $out/usr/bin $out/
+      cp -r $out/usr/share $out/
+
+      rm -r $out/usr
+    '';
+
+
+    meta = with lib; {
+      description = "Launcher for RuneScape 3, the current main RuneScape";
+      homepage = "https://www.runescape.com/";
+      license = licenses.unfree;
+      maintainers = with lib.maintainers; [ grburst ];
+      platforms = [ "x86_64-linux" ];
+    };
+  };
+
+in
+
+  /*
+  * We can patch the runescape launcher, but it downloads a client at runtime and checks it for changes.
+  * For that we need use a buildFHSUserEnv.
+  * FHS simulates a classic linux shell
+  */
+  buildFHSUserEnv {
+   name = "RuneScape";
+   targetPkgs = pkgs: [
+     runescape
+     dpkg glibc gcc-unwrapped
+     libSM libXxf86vm libX11 glib pango cairo gtk2-x11 zlib openssl
+     libpulseaudio
+     xorg.libX11
+     SDL2 xorg_sys_opengl libGL
+   ];
+   multiPkgs = pkgs: [ libGL ];
+   runScript = "runescape-launcher";
+}
diff --git a/pkgs/games/runescape3/default.nix b/pkgs/games/runescape3/default.nix
deleted file mode 100644
index b6462c23d801..000000000000
--- a/pkgs/games/runescape3/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{ stdenv, lib, buildFHSUserEnv, dpkg, glibc, gcc-unwrapped, autoPatchelfHook, fetchurl, wrapGAppsHook
-  , gnome2, xorg
-  , libSM, libXxf86vm, libX11, glib, pango, cairo, gtk2-x11, zlib, openssl
-  , libpulseaudio
-  , SDL2, xorg_sys_opengl, libGL
-}:
-let
-
-  version = "2.2.9";
-  pname = "runescape-launcher";
-
-  src = fetchurl {
-    url = "https://content.runescape.com/downloads/ubuntu/pool/non-free/r/${pname}/${pname}_${version}_amd64.deb";
-    sha256 = "0r5v1pwh0aas31b1d3pkrc8lqmqz9b4fml2b4kxmg5xzp677h271";
-  };
-
-  runescape = stdenv.mkDerivation {
-    name = pname;
-    system = "x86_64-linux";
-
-    inherit src;
-
-    nativeBuildInputs = [
-      autoPatchelfHook
-      wrapGAppsHook
-      dpkg
-    ];
-
-    buildInputs = [
-      glibc
-      gcc-unwrapped
-      libSM
-      libXxf86vm
-      libX11
-      glib
-      pango
-      cairo
-      gtk2-x11
-      zlib
-      openssl
-    ];
-
-    runtimeDependencies = [
-      libpulseaudio.out
-
-      libGL.out
-      SDL2.out
-      xorg_sys_opengl.out
-      openssl.out
-      zlib.out
-    ];
-
-    unpackPhase = "true";
-
-    preBuildPhase = ''
-      export DH_VERBOSE=1
-    '';
-
-    envVarsWithXmodifiers = ''
-      export MESA_GLSL_CACHE_DIR=~/Jagex
-      export GDK_SCALE=2
-      unset XMODIFIERS
-    '';
-
-    installPhase = ''
-      mkdir -p $out/bin $out/share
-      dpkg -x $src $out
-
-      substituteInPlace $out/usr/bin/runescape-launcher \
-        --replace "/bin/sh" "/usr/bin/env sh" \
-        --replace "unset XMODIFIERS" "$envVarsWithXmodifiers" \
-        --replace "/usr/share/games/runescape-launcher/runescape" "$out/share/games/runescape-launcher/runescape"
-
-      cp -r $out/usr/bin $out/
-      cp -r $out/usr/share $out/
-
-      rm -rf $out/usr
-    '';
-
-
-    meta = with lib; {
-      description = "Launcher for RuneScape 3, the current main RuneScape";
-      homepage = "https://www.runescape.com/";
-      license = licenses.unfree;
-      maintainers = with lib.maintainers; [ grburst ];
-      platforms = [ "x86_64-linux" ];
-    };
-  };
-
-in
-
-  /*
-  * We can patch the runescape launcher, but it downloads a client at runtime and checks it for changes.
-  * For that we need use a buildFHSUserEnv.
-  * FHS simulates a classic linux shell
-  */
-  buildFHSUserEnv {
-   name = "RuneScape";
-   targetPkgs = pkgs: [
-     runescape
-     dpkg glibc gcc-unwrapped
-     libSM libXxf86vm libX11 glib pango cairo gtk2-x11 zlib openssl
-     libpulseaudio
-     xorg.libX11
-     SDL2 xorg_sys_opengl libGL
-   ];
-   multiPkgs = pkgs: [ libGL ];
-   runScript = "runescape-launcher";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c98a5d0316a7..3646b018d589 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8803,7 +8803,7 @@ with pkgs;
 
   runelite = callPackage ../games/runelite { };
 
-  runescape = callPackage ../games/runescape3 { };
+  runescape = callPackage ../games/runescape-launcher { };
 
   runningx = callPackage ../tools/X11/runningx { };
 
