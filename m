From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] libyafaray: 3.5.1 -> unstable-2022-09-17
Date: Mon, 05 Sep 2022 06:38:20 +0000
Message-ID: <189813.patch.8e819696fea3@nixpkgs.nixlore.dev>
In-Reply-To: <189813@nixpkgs.nixlore.dev>
References: <189813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189813/commits/8e819696fea32a10916a6bcf70d4798b7bcf56c1
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* fixes build
* enable aarch64-linux platform
---
 pkgs/tools/graphics/libyafaray/default.nix   | 63 ++++++++++++++++++++
 pkgs/tools/graphics/yafaray-core/default.nix | 39 ------------
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  4 +-
 4 files changed, 66 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/tools/graphics/libyafaray/default.nix
 delete mode 100644 pkgs/tools/graphics/yafaray-core/default.nix

diff --git a/pkgs/tools/graphics/libyafaray/default.nix b/pkgs/tools/graphics/libyafaray/default.nix
new file mode 100644
index 000000000000..11e3dc6fafd9
--- /dev/null
+++ b/pkgs/tools/graphics/libyafaray/default.nix
@@ -0,0 +1,63 @@
+{ boost165
+, cmake
+, fetchFromGitHub
+, freetype
+, ilmbase
+, lib
+, libjpeg
+, libtiff
+, libxml2
+, opencv
+, openexr
+, pkg-config
+, stdenv
+, swig
+, zlib
+, withPython ? true, python3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libyafaray";
+  version = "unstable-2022-09-17";
+
+  src = fetchFromGitHub {
+    owner  = "YafaRay";
+    repo   = "libYafaRay";
+    rev    = "6e8c45fb150185b3356220e5f99478f20408ee49";
+    sha256 = "sha256-UVBA1vXOuLg4RT+BdF4rhbZ6I9ySeZX0N81gh3MH84I=";
+  };
+
+  preConfigure = ''
+    NIX_CFLAGS_COMPILE+=" -isystem ${ilmbase.dev}/include/OpenEXR"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost165
+    freetype
+    ilmbase
+    libjpeg
+    libtiff
+    libxml2
+    opencv
+    openexr
+    swig
+    zlib
+  ] ++ lib.optional withPython python3;
+
+  meta = with lib; {
+    description = "A free, open source raytracer";
+    downloadPage = "https://github.com/YafaRay/libYafaRay";
+    homepage = "http://www.yafaray.org";
+    maintainers = with maintainers; [ hodapp ];
+    license = licenses.lgpl21;
+    platforms = [ "aarch64-linux" "x86_64-linux" ];
+  };
+}
+
+# TODO: Add optional Ruby support
+# TODO: Add Qt support? (CMake looks for it, but what for?)
diff --git a/pkgs/tools/graphics/yafaray-core/default.nix b/pkgs/tools/graphics/yafaray-core/default.nix
deleted file mode 100644
index cd9faa85ab1d..000000000000
--- a/pkgs/tools/graphics/yafaray-core/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, opencv, zlib
-, libxml2, freetype, libjpeg, libtiff, swig, openexr
-, ilmbase, boost165
-, withPython ? true, python3
-}:
-
-stdenv.mkDerivation rec {
-
-    pname = "yafaray-core";
-    version = "3.5.1";
-
-    src = fetchFromGitHub {
-      owner  = "YafaRay";
-      repo   = "Core";
-      rev    = "v${version}";
-      sha256 = "043ixf3h4ay2fahsw9lh0pha82f7ri04mlfhvn2pg251012jvhrx";
-    };
-
-    preConfigure = ''
-      NIX_CFLAGS_COMPILE+=" -isystem ${ilmbase.dev}/include/OpenEXR"
-    '';
-
-    nativeBuildInputs = [ cmake pkg-config ];
-    buildInputs = [
-      boost165 opencv zlib libxml2 freetype libjpeg libtiff
-      swig openexr ilmbase
-    ] ++ lib.optional withPython python3;
-
-    meta = with lib; {
-      description = "A free, open source raytracer";
-      homepage = "http://www.yafaray.org";
-      maintainers = with maintainers; [ hodapp ];
-      license = licenses.lgpl21;
-      platforms = [ "x86_64-linux" ];
-    };
-  }
-
-# TODO: Add optional Ruby support
-# TODO: Add Qt support? (CMake looks for it, but what for?)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ae2284377c0..28d79cb0b514 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1559,6 +1559,7 @@ mapAliases ({
   ### Y ###
 
   yacc = bison; # moved from top-level 2021-03-14
+  yafaray-core = libyafaray; # Added 2022-09-23
   yarssr = throw "yarssr has been removed as part of the python2 deprecation"; # Added 2022-01-15
   youtubeDL = throw "'youtubeDL' has been renamed to/replaced by 'youtube-dl'"; # Converted to throw 2022-02-22
   ytop = throw "ytop has been abandoned by upstream. Consider switching to bottom instead";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d5be4d0f461..f1331ca931dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8714,6 +8714,8 @@ with pkgs;
 
   libwebsockets = callPackage ../development/libraries/libwebsockets { };
 
+  libyafaray = callPackage ../tools/graphics/libyafaray { };
+
   licensee = callPackage ../tools/package-management/licensee { };
 
   lidarr = callPackage ../servers/lidarr { };
@@ -12702,8 +12704,6 @@ with pkgs;
 
   xwinwrap = callPackage ../tools/X11/xwinwrap {};
 
-  yafaray-core = callPackage ../tools/graphics/yafaray-core { stdenv = gcc10StdenvCompat; };
-
   yajsv = callPackage ../tools/misc/yajsv { };
 
   yallback = callPackage ../development/tools/analysis/yallback { };
