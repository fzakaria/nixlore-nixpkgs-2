From: "Lucas Ransan" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rigsofrods: 0.4.7.0 -> 2021.04
Date: Mon, 26 Jul 2021 09:53:38 +0000
Message-ID: <131564.patch.dc79869d8875@nixpkgs.nixlore.dev>
In-Reply-To: <131564@nixpkgs.nixlore.dev>
References: <131564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131564/commits/dc79869d88752d9a39514a212c642a8bebc8efb9
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/ogrepaged/default.nix           | 40 -----------
 pkgs/games/rigsofrods/default.nix             | 69 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  9 ++-
 3 files changed, 55 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/development/libraries/ogrepaged/default.nix

diff --git a/pkgs/development/libraries/ogrepaged/default.nix b/pkgs/development/libraries/ogrepaged/default.nix
deleted file mode 100644
index 0aefedb52575..000000000000
--- a/pkgs/development/libraries/ogrepaged/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchurl, fetchpatch, cmake, pkg-config, ois, ogre, libX11, boost }:
-
-stdenv.mkDerivation rec {
-  pname = "ogre-paged";
-  version = "1.2.0";
-
-  src = fetchurl {
-    url = "https://github.com/RigsOfRods/ogre-pagedgeometry/archive/v${version}.tar.gz";
-    sha256 = "17j7rw9wbkynxbhm2lay3qgjnnagb2vd5jn9iijnn2lf8qzbgy82";
-  };
-
-  patches = [
-    # These patches come from https://github.com/RigsOfRods/ogre-pagedgeometry/pull/6
-    # and make ogre-paged build with ogre-1.10.
-    (fetchpatch {
-      url = "https://github.com/RigsOfRods/ogre-pagedgeometry/commit/2d4df577decba37ec3cdafc965deae0f6d31fe45.patch";
-      sha256 = "0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73";
-    })
-    (fetchpatch {
-      url = "https://github.com/RigsOfRods/ogre-pagedgeometry/commit/4d81789ec6f55e294a5ad040ea7abe2b415cbc92.patch";
-      sha256 = "17q8djdz2y3g46azxc3idhyvi6vf0sqkxld4bbyp3l9zn7dq76rp";
-    })
-    (fetchpatch {
-      url = "https://github.com/RigsOfRods/ogre-pagedgeometry/commit/10f7c5ce5b422e9cbac59d466f3567a24c8831a4.patch";
-      sha256 = "1kk0dbadzg73ai99l3w04q51sil36vzbkaqc79mdwy0vjrn4ardb";
-    })
-  ];
-
-  buildInputs = [ ois ogre libX11 boost ];
-  nativeBuildInputs = [ cmake pkg-config ];
-
-  cmakeFlags = [ "-DPAGEDGEOMETRY_BUILD_SAMPLES=OFF" ];
-
-  meta = {
-    description = "Paged Geometry for Ogre3D";
-    homepage = "https://github.com/RigsOfRods/ogre-paged";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/games/rigsofrods/default.nix b/pkgs/games/rigsofrods/default.nix
index 72c8a49939d3..c5cc3cee3862 100644
--- a/pkgs/games/rigsofrods/default.nix
+++ b/pkgs/games/rigsofrods/default.nix
@@ -1,38 +1,71 @@
-{ fetchFromGitHub, lib, stdenv, wxGTK30, freeimage, cmake, zziplib, libGLU, libGL, boost,
-  pkg-config, libuuid, openal, ogre, ois, curl, gtk2, mygui, unzip,
-  angelscript, ogrepaged, mysocketw, libxcb
-  }:
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libuuid
+, openal
+, ogre
+, ogre-caelum
+, ois
+, mygui
+, curl
+, mysocketw
+, angelscript
+, fmt
+, rapidjson
+, xorg
+}:
 
 stdenv.mkDerivation rec {
-  version = "0.4.7.0";
+  version = "2021.04";
   pname = "rigsofrods";
 
   src = fetchFromGitHub {
     owner = "RigsOfRods";
     repo = "rigs-of-rods";
     rev = version;
-    sha256 = "0cb1il7qm45kfhh6h6jwfpxvjlh2dmg8z1yz9kj4d6098myf2lg4";
+    sha256 = "xV3GXVZhoRYVNFqOPCFKDnabhew2UuULQv4p8UKMAsU=";
+    fetchSubmodules = true;
   };
 
-  installPhase = ''
-    sed -e "s@/usr/local/lib/OGRE@${ogre}/lib/OGRE@" -i ../tools/linux/binaries/plugins.cfg
-    mkdir -p $out/share/rigsofrods
-    cp -r bin/* $out/share/rigsofrods
-    cp ../tools/linux/binaries/plugins.cfg $out/share/rigsofrods
+  postPatch = ''
+    sed -i '/set(PLUGINS_FOLDER "lib")/d' source/main/CMakeLists.txt
+  '';
+
+  postInstall = ''
     mkdir -p $out/bin
-    ln -s $out/share/rigsofrods/{RoR,RoRConfig} $out/bin
+    ln -s $out/share/rigsofrods/RoR $out/bin
   '';
 
-  nativeBuildInputs = [ cmake pkg-config unzip ];
-  buildInputs = [ wxGTK30 freeimage zziplib libGLU libGL boost
-    libuuid openal ogre ois curl gtk2 mygui angelscript
-    ogrepaged mysocketw libxcb ];
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [
+    ogre
+    ogre-caelum
+    ois
+    mygui
+    fmt
+    openal
+    curl
+    mysocketw
+    angelscript
+    rapidjson
+    xorg.libX11
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_DEV_VERSION=off"
+    "-DUSE_PACKAGE_MANAGER=off"
+    "-DCMAKE_CXX_FLAGS=-Wno-error=format-security"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/share/rigsofrods"
+    "-DOGRE_PLUGIN_DIR=${ogre}/lib/OGRE"
+  ];
 
   meta = with lib; {
     description = "3D simulator game where you can drive, fly and sail various vehicles";
-    homepage = "http://rigsofrods.sourceforge.net/";
+    homepage = "https://www.rigsofrods.org";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ raskin ];
+    maintainers = with maintainers; [ raskin luc65r ];
     platforms = platforms.linux;
     hydraPlatforms = [];
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f747012ed96..beea873a4334 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17710,7 +17710,6 @@ in
   ogre1_10 = callPackage ../development/libraries/ogre/1.10.x.nix {};
   ogre1_11 = callPackage ../development/libraries/ogre/1.11.x.nix {};
 
-  ogrepaged = callPackage ../development/libraries/ogrepaged { };
   ogre-caelum = callPackage ../development/libraries/ogre-caelum { };
 
   olm = callPackage ../development/libraries/olm { };
@@ -29339,13 +29338,13 @@ in
   rftg = callPackage ../games/rftg { };
 
   rigsofrods = callPackage ../games/rigsofrods {
-    angelscript = angelscript_2_22;
-    ogre = ogre1_9;
-    ogrepaged = ogrepaged.override {
-      ogre = ogre1_9;
+    ogre = ogre1_11;
+    ogre-caelum = ogre-caelum.override {
+      ogre = ogre1_11;
     };
     mygui = mygui.override {
       withOgre = true;
+      ogre = ogre1_11;
     };
   };
 
