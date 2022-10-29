From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rigsofrods: 0.4.7.0 -> 2022.12
Date: Sat, 29 Oct 2022 16:05:35 +0000
Message-ID: <198487.patch.91e78f75fd33@nixpkgs.nixlore.dev>
In-Reply-To: <198487@nixpkgs.nixlore.dev>
References: <198487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198487/commits/91e78f75fd33f66016ad2c717341e95a22e475df
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ogre/1.11.x.nix    | 110 ++++++++++++++++++
 .../libraries/ogrepaged/default.nix           |  45 ++++---
 pkgs/games/rigsofrods/default.nix             |  80 +++++++++----
 pkgs/top-level/all-packages.nix               |  12 +-
 4 files changed, 197 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/libraries/ogre/1.11.x.nix

diff --git a/pkgs/development/libraries/ogre/1.11.x.nix b/pkgs/development/libraries/ogre/1.11.x.nix
new file mode 100644
index 000000000000..1a7f3f5b2feb
--- /dev/null
+++ b/pkgs/development/libraries/ogre/1.11.x.nix
@@ -0,0 +1,110 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, pkg-config
+, unzip
+, boost
+, freeimage
+, freetype
+, libpng
+, ois
+, zziplib
+  # linux
+, freeglut
+, libGL
+, libGLU
+, libICE
+, libSM
+, libX11
+, libXaw
+, libXmu
+, libXrandr
+, libXrender
+, libXt
+, libXxf86vm
+, xorgproto
+  # darwin
+, AGL
+, Cocoa
+  # optional
+, withNvidiaCg ? false
+, nvidia_cg_toolkit
+, withSamples ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ogre";
+  version = "1.11.6";
+
+  src = fetchFromGitHub {
+    owner = "OGRECave";
+    repo = "ogre";
+    rev = "v${version}";
+    sha256 = "sha256-lCRa3sloF0o7Wz8QAuPyJTXYrvNmAfuKsz/DzjgSyls=";
+  };
+
+  # Fix for ARM.
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/OGRECave/ogre/commit/8ec086e9bc2e24fab373b514c572483b69071d69.patch";
+      sha256 = "sha256-22wlJPZ7lRIPAMqvpI/2YI0neQjGi1UXt8y5zNSpxCw=";
+    })
+    (fetchpatch {
+      url = "https://github.com/OGRECave/ogre/commit/0873244cc06b613ca2afbcb5522fe9ef89f111c5.patch";
+      sha256 = "sha256-xGvlMB55B2rdthxNMIM5iFf9p/6zuE8bGL9P04qtweQ=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    unzip
+  ];
+
+  buildInputs = [
+    boost
+    freeimage
+    freetype
+    libpng
+    ois
+    zziplib
+  ] ++ lib.optionals stdenv.isLinux [
+    freeglut
+    libGL
+    libGLU
+    libICE
+    libSM
+    libX11
+    libXaw
+    libXmu
+    libXrandr
+    libXrender
+    libXt
+    libXxf86vm
+    xorgproto
+  ] ++ lib.optionals stdenv.isDarwin [
+    AGL
+    Cocoa
+  ] ++ lib.optionals withNvidiaCg [
+    nvidia_cg_toolkit
+  ];
+
+  cmakeFlags = [
+    "-DOGRE_BUILD_SAMPLES=${toString withSamples}"
+    "-DOGRE_RESOURCEMANAGER_STRICT=0"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "-DOGRE_BUILD_LIBS_AS_FRAMEWORKS=FALSE"
+  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+    "-DCMAKE_OSX_ARCHITECTURES=arm64"
+  ];
+
+  meta = {
+    description = "3D Object-Oriented Graphics Rendering Engine";
+    homepage = "https://www.ogre3d.org/";
+    maintainers = with lib.maintainers; [ raskin wegank ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/libraries/ogrepaged/default.nix b/pkgs/development/libraries/ogrepaged/default.nix
index 8209d32f759a..161d753a3f36 100644
--- a/pkgs/development/libraries/ogrepaged/default.nix
+++ b/pkgs/development/libraries/ogrepaged/default.nix
@@ -1,42 +1,39 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, pkg-config, ois, ogre, libX11, boost }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, ogre
+}:
 
 stdenv.mkDerivation rec {
   pname = "ogre-paged";
-  version = "1.2.0";
+  version = "unstable-2020-01-28";
 
   src = fetchFromGitHub {
     owner = "RigsOfRods";
     repo = "ogre-pagedgeometry";
-    rev = "v${version}";
-    sha256 = "sha256-EwtTV8cbhDv0Bgj7i3qgq4hLETwd5B2GFEegwozlY9U=";
+    rev = "9b4ee07dd7a884c667fc4051523b26b746bbd2c7";
+    sha256 = "sha256-9LkZVQXgEzfjQS1rclWtyNzJAgRLyaXZmzlWclF62lk=";
   };
 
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
+  postPatch = ''
+    sed -i '/libdir/d' CMakeLists.txt
+  '';
 
-  buildInputs = [ ois ogre libX11 boost ];
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
-  cmakeFlags = [ "-DPAGEDGEOMETRY_BUILD_SAMPLES=OFF" ];
+  buildInputs = [
+    ogre
+  ];
 
   meta = {
     description = "Paged Geometry for Ogre3D";
     homepage = "https://github.com/RigsOfRods/ogre-paged";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/games/rigsofrods/default.nix b/pkgs/games/rigsofrods/default.nix
index 580f0ef2b1dd..c7a44ab0aff8 100644
--- a/pkgs/games/rigsofrods/default.nix
+++ b/pkgs/games/rigsofrods/default.nix
@@ -1,40 +1,80 @@
-{ fetchFromGitHub, lib, stdenv, wxGTK30, freeimage, cmake, zziplib, libGLU, libGL, boost,
-  pkg-config, libuuid, openal, ogre, ois, curl, gtk3, mygui, unzip,
-  angelscript, ogrepaged, mysocketw, libxcb
-  }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, makeWrapper
+, pkg-config
+, unzip
+, ogre
+, openal
+, ois
+, mygui
+, fmt
+, rapidjson
+, mysocketw
+, angelscript
+, curl
+, ogrepaged
+, libX11
+, darwin
+}:
 
 stdenv.mkDerivation rec {
-  version = "0.4.7.0";
   pname = "rigsofrods";
+  version = "2022.12";
 
   src = fetchFromGitHub {
     owner = "RigsOfRods";
     repo = "rigs-of-rods";
     rev = version;
-    sha256 = "0cb1il7qm45kfhh6h6jwfpxvjlh2dmg8z1yz9kj4d6098myf2lg4";
+    hash = "sha256-o/5MNqkzxuSvzZZjLy14OTGTaSt3Gz74+V4TInZVWAo=";
+    fetchSubmodules = true;
   };
 
-  patches = [
-    ./gtk3.patch
+  postPatch = ''
+    sed -i '/set(PLUGINS_FOLDER "lib")/d' source/main/CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    pkg-config
+    unzip
+  ];
+
+  buildInputs = [
+    ogre
+    openal
+    ois
+    mygui
+    fmt
+    rapidjson
+    mysocketw
+    angelscript
+    curl
+    ogrepaged
+    libX11
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.OpenAL
   ];
 
-  installPhase = ''
-    sed -e "s@/usr/local/lib/OGRE@${ogre}/lib/OGRE@" -i ../tools/linux/binaries/plugins.cfg
-    mkdir -p $out/share/rigsofrods
-    cp -r bin/* $out/share/rigsofrods
-    cp ../tools/linux/binaries/plugins.cfg $out/share/rigsofrods
+  cmakeFlags = [
+    "-DBUILD_DEV_VERSION=off"
+    "-DUSE_PACKAGE_MANAGER=off"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/share/rigsofrods"
+    "-DOGRE_PLUGIN_DIR=${ogre}/lib/OGRE"
+  ];
+
+  NIX_CFLAGS_COMPILE = "-Wno-format-security";
+
+  postInstall = ''
     mkdir -p $out/bin
-    ln -s $out/share/rigsofrods/{RoR,RoRConfig} $out/bin
+    makeWrapper $out/share/rigsofrods/RoR $out/bin/RoR
   '';
 
-  nativeBuildInputs = [ cmake pkg-config unzip ];
-  buildInputs = [ wxGTK30 freeimage zziplib libGLU libGL boost
-    libuuid openal ogre ois curl gtk3 mygui angelscript
-    ogrepaged mysocketw libxcb ];
-
   meta = with lib; {
     description = "3D simulator game where you can drive, fly and sail various vehicles";
-    homepage = "https://rigsofrods.sourceforge.net/";
+    homepage = "https://www.rigsofrods.org";
     license = licenses.gpl3;
     maintainers = with maintainers; [ raskin ];
     platforms = platforms.linux;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7afeef86bd2c..e8a7b0cb997a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22776,9 +22776,12 @@ with pkgs;
   };
   ogre1_9 = callPackage ../development/libraries/ogre/1.9.x.nix { };
   ogre1_10 = callPackage ../development/libraries/ogre/1.10.x.nix { };
+  ogre1_11 = callPackage ../development/libraries/ogre/1.11.x.nix {
+    inherit (darwin.apple_sdk.frameworks) AGL Cocoa;
+  };
 
   ogrepaged = callPackage ../development/libraries/ogrepaged {
-    ogre = ogre1_9;
+    ogre = ogre1_11;
   };
 
   olm = callPackage ../development/libraries/olm { };
@@ -36058,12 +36061,9 @@ with pkgs;
   rftg = callPackage ../games/rftg { };
 
   rigsofrods = callPackage ../games/rigsofrods {
-    angelscript = angelscript_2_22;
-    ogre = ogre1_9;
-    ogrepaged = ogrepaged.override {
-      ogre = ogre1_9;
-    };
+    ogre = ogre1_11;
     mygui = mygui.override {
+      ogre = ogre1_11;
       withOgre = true;
     };
   };
