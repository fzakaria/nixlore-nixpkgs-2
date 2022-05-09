From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] mathematica: more fixes from reviews of #172136
Date: Mon, 09 May 2022 06:42:03 +0000
Message-ID: <172136.patch.df3b41bb2ee7@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136/commits/df3b41bb2ee7f7e585ab5e41861c0c43bd584dfa
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/10.nix           | 21 +++++++++++++------
 .../science/math/mathematica/11.nix           | 21 +++++++++++--------
 .../science/math/mathematica/9.nix            | 11 ++++++----
 .../science/math/mathematica/default.nix      |  9 +++-----
 .../science/math/mathematica/generic.nix      | 19 ++++++++++-------
 pkgs/top-level/all-packages.nix               |  7 +------
 6 files changed, 49 insertions(+), 39 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/10.nix b/pkgs/applications/science/math/mathematica/10.nix
index 28defa37c3b7..d1397d228df0 100644
--- a/pkgs/applications/science/math/mathematica/10.nix
+++ b/pkgs/applications/science/math/mathematica/10.nix
@@ -1,21 +1,30 @@
-{ lib, stdenv
-, coreutils
+{ lib
 , patchelf
 , requireFile
-, lang, meta, name, src, version
+, stdenv
+# arguments from default.nix
+, lang
+, meta
+, name
+, src
+, version
+# dependencies
 , alsa-lib
+, coreutils
+, cudaPackages
 , fontconfig
 , freetype
 , gcc
 , glib
+, libuuid
+, libxml2
 , ncurses
 , opencv2
 , openssl
 , unixODBC
 , xorg
-, libxml2
-, libuuid
-, cudaSupport, cudaPackages
+# options
+, cudaSupport
 }:
 
 let
diff --git a/pkgs/applications/science/math/mathematica/11.nix b/pkgs/applications/science/math/mathematica/11.nix
index 1de0fd592eb1..50f2644a10b7 100644
--- a/pkgs/applications/science/math/mathematica/11.nix
+++ b/pkgs/applications/science/math/mathematica/11.nix
@@ -1,19 +1,26 @@
-{ lib, stdenv
-, coreutils
+{ lib
 , patchelf
 , requireFile
-, callPackage
+, stdenv
+# arguments from default.nix
 , lang
 , meta
 , name
 , src
 , version
+# dependencies
 , alsa-lib
+, coreutils
+, cudaPackages
 , dbus
 , fontconfig
 , freetype
 , gcc
 , glib
+, libGL
+, libGLU
+, libuuid
+, libxml2
 , ncurses
 , opencv2
 , openssl
@@ -21,12 +28,8 @@
 , xkeyboard_config
 , xorg
 , zlib
-, libxml2
-, libuuid
-, lang ? "en"
-, libGL
-, libGLU
-, cudaSupport, cudaPackages
+# options
+, cudaSupport
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/applications/science/math/mathematica/9.nix b/pkgs/applications/science/math/mathematica/9.nix
index 32c0850063a2..c3d74d8a0027 100644
--- a/pkgs/applications/science/math/mathematica/9.nix
+++ b/pkgs/applications/science/math/mathematica/9.nix
@@ -1,14 +1,17 @@
 { lib
+, patchelf
+, requireFile
 , stdenv
+# arguments from default.nix
 , lang
 , meta
 , name
 , src
 , version
-, coreutils
-, patchelf
-, requireFile
+# dependencies
 , alsa-lib
+, coreutils
+, cudaPackages
 , fontconfig
 , freetype
 , gcc
@@ -18,8 +21,8 @@
 , openssl
 , unixODBC
 , xorg
+# options
 , cudaSupport
-, cudaPackages
 }:
 
 let
diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 9864df9f4e4b..e48af60cc2fb 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -1,7 +1,8 @@
 { callPackage
+, config
 , lib
 , cudaPackages
-, cudaSupport ? false
+, cudaSupport ? config.cudaSupport or false
 , lang ? "en"
 , version ? null
 }:
@@ -9,7 +10,7 @@
 let versions = callPackage ./versions.nix { };
 
     matching-versions =
-      lib.sort compareVersions (lib.filter
+      lib.sort (v1: v2: lib.versionAtLeast v1.version v2.version) (lib.filter
         (v: v.lang == lang
             && (if version == null then true else isMatching v.version version))
         versions);
@@ -26,10 +27,6 @@ let versions = callPackage ./versions.nix { };
                then specific-drv
                else ./generic.nix;
 
-    compareVersions = v1: v2:
-      let f = v: map lib.toInt (lib.versions.splitVersion v.version);
-      in lib.compareLists lib.compare (f v1) (f v2) > 0;
-
     isMatching = v1: v2:
       let as      = lib.splitVersion v1;
           bs      = lib.splitVersion v2;
diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
index f707b3ace6d1..0f4819172cea 100644
--- a/pkgs/applications/science/math/mathematica/generic.nix
+++ b/pkgs/applications/science/math/mathematica/generic.nix
@@ -1,15 +1,18 @@
-{ lib
-, stdenv
-, addOpenGLRunpath
+{ addOpenGLRunpath
 , autoPatchelfHook
+, lib
 , makeWrapper
-, meta
-, name
 , requireFile
 , runCommand
-, src
+, stdenv
 , symlinkJoin
+# arguments from default.nix
+, lang
+, meta
+, name
+, src
 , version
+# dependencies
 , alsa-lib
 , cudaPackages
 , cups
@@ -41,8 +44,8 @@
 , xkeyboard_config
 , xorg
 , zlib
-, cudaSupport ? false
-, lang ? "en"
+# options
+, cudaSupport
 }:
 
 let cudaEnv = symlinkJoin {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9711a2b1aac..62535438021e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32926,22 +32926,17 @@ with pkgs;
   magma = callPackage ../development/libraries/science/math/magma { };
   clmagma = callPackage ../development/libraries/science/math/clmagma { };
 
-  mathematica = callPackage ../applications/science/math/mathematica {
-    inherit callPackage;
-  };
+  mathematica = callPackage ../applications/science/math/mathematica { };
 
   mathematica-cuda = callPackage ../applications/science/math/mathematica {
-    inherit callPackage;
     cudaSupport = true;
   };
 
   mathematica9 = callPackage ../applications/science/math/mathematica {
-    inherit callPackage;
     version = "9";
   };
 
   mathematica10 = callPackage ../applications/science/math/mathematica {
-    inherit callPackage;
     version = "10";
   };
 
