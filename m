From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] zdoom: move to games/doom-ports
Date: Mon, 01 May 2023 19:29:00 +0000
Message-ID: <229348.patch.510bdda93872@nixpkgs.nixlore.dev>
In-Reply-To: <229348@nixpkgs.nixlore.dev>
References: <229348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229348/commits/510bdda9387249d761cd78ffadd4dc40ca67402c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/zdoom/bcc-git.nix       | 32 +++++++++++
 .../doom-ports/zdoom/bcc-warning-fix.patch    | 25 +++++++++
 pkgs/games/doom-ports/zdoom/default.nix       | 55 +++++++++++++++++++
 pkgs/games/doom-ports/zdoom/zdbsp.nix         | 37 +++++++++++++
 pkgs/games/zdoom/bcc-git.nix                  | 32 -----------
 pkgs/games/zdoom/bcc-warning-fix.patch        | 25 ---------
 pkgs/games/zdoom/default.nix                  | 55 -------------------
 pkgs/games/zdoom/zdbsp.nix                    | 37 -------------
 pkgs/top-level/all-packages.nix               | 12 ++--
 9 files changed, 155 insertions(+), 155 deletions(-)
 create mode 100644 pkgs/games/doom-ports/zdoom/bcc-git.nix
 create mode 100644 pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch
 create mode 100644 pkgs/games/doom-ports/zdoom/default.nix
 create mode 100644 pkgs/games/doom-ports/zdoom/zdbsp.nix
 delete mode 100644 pkgs/games/zdoom/bcc-git.nix
 delete mode 100644 pkgs/games/zdoom/bcc-warning-fix.patch
 delete mode 100644 pkgs/games/zdoom/default.nix
 delete mode 100644 pkgs/games/zdoom/zdbsp.nix

diff --git a/pkgs/games/doom-ports/zdoom/bcc-git.nix b/pkgs/games/doom-ports/zdoom/bcc-git.nix
new file mode 100644
index 000000000000..aa3fdeca183a
--- /dev/null
+++ b/pkgs/games/doom-ports/zdoom/bcc-git.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  pname = "doom-bcc";
+  version = "unstable-2018-01-04";
+
+  src = fetchFromGitHub {
+    owner = "wormt";
+    repo = "bcc";
+    rev = "d58b44d9f18b28fd732c27113e5607a454506d19";
+    sha256 = "1m83ip40ln61qrvb1fbgaqbld2xip9n3k817lwkk1936pml9zcrq";
+  };
+
+  enableParallelBuilding = true;
+  makeFlags = ["CC=${stdenv.cc.targetPrefix}cc"];
+
+  patches = [ ./bcc-warning-fix.patch ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,lib,share/doc}
+    install -m755 bcc $out/bin/bcc
+    cp -av doc $out/share/doc/bcc
+    cp -av lib $out/lib/bcc
+  '';
+
+  meta = with lib; {
+    description = "Compiler for Doom/Hexen scripts (ACS, BCS)";
+    homepage = "https://github.com/wormt/bcc";
+    license = licenses.mit;
+    maintainers = with maintainers; [ertes];
+  };
+}
diff --git a/pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch b/pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch
new file mode 100644
index 000000000000..4a352cb1e471
--- /dev/null
+++ b/pkgs/games/doom-ports/zdoom/bcc-warning-fix.patch
@@ -0,0 +1,25 @@
+From c6ac05c96b7908ccd35f3908fc0f13650b0583c0 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Ertugrul=20S=C3=B6ylemez?= <esz@posteo.de>
+Date: Sat, 3 Feb 2018 17:08:54 +0100
+Subject: [PATCH] Remove -Werror
+
+---
+ Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Makefile b/Makefile
+index bbe2c75..3357d2d 100644
+--- a/Makefile
++++ b/Makefile
+@@ -4,7 +4,7 @@ EXE=bcc
+ BUILD_DIR=build
+ CC=gcc
+ INCLUDE=-Isrc -I src/parse
+-OPTIONS=-Wall -Werror -Wno-unused -std=c99 -pedantic -Wstrict-aliasing \
++OPTIONS=-Wall -Wno-unused -std=c99 -pedantic -Wstrict-aliasing \
+ 	-Wstrict-aliasing=2 -Wmissing-field-initializers -D_BSD_SOURCE \
+ 	-D_DEFAULT_SOURCE $(INCLUDE)
+ VERSION_FILE=$(BUILD_DIR)/version.c
+-- 
+2.15.1
+
diff --git a/pkgs/games/doom-ports/zdoom/default.nix b/pkgs/games/doom-ports/zdoom/default.nix
new file mode 100644
index 000000000000..3a31f8fdfb5f
--- /dev/null
+++ b/pkgs/games/doom-ports/zdoom/default.nix
@@ -0,0 +1,55 @@
+{ lib, stdenv, fetchurl, p7zip, cmake
+, SDL2, openal, fluidsynth, soundfont-fluid, bzip2, zlib, libjpeg, game-music-emu
+, libsndfile, mpg123 }:
+
+stdenv.mkDerivation rec {
+  pname = "zdoom";
+  majorVersion = "2.8";
+  version = "${majorVersion}.1";
+
+  src = fetchurl {
+    url = "https://zdoom.org/files/zdoom/${majorVersion}/zdoom-${version}-src.7z";
+    sha256 = "0453fqrh9l00xwphfxni5qkf9y134n3s1mr1dvi5cbkxcva7j8bq";
+  };
+
+  nativeBuildInputs = [ p7zip cmake ];
+  buildInputs = [
+    SDL2 openal fluidsynth bzip2 zlib libjpeg game-music-emu libsndfile mpg123
+  ];
+
+  cmakeFlags = [
+    "-DFORCE_INTERNAL_GME=OFF"
+    "-DGME_INCLUDE_DIR=${game-music-emu}/include"
+    "-DGME_LIBRARIES=${game-music-emu}/lib/libgme.so"
+  ];
+
+  sourceRoot = ".";
+
+  NIX_CFLAGS_LINK = [ "-lopenal" "-lfluidsynth" ];
+
+  preConfigure = ''
+    sed -i \
+      -e "s@/usr/share/sounds/sf2/@${soundfont-fluid}/share/soundfonts/@g" \
+      -e "s@FluidR3_GM.sf2@FluidR3_GM2-2.sf2@g" \
+      src/sound/music_fluidsynth_mididevice.cpp
+  '';
+
+  installPhase = ''
+    install -Dm755 zdoom "$out/lib/zdoom/zdoom"
+    for i in *.pk3; do
+      install -Dm644 "$i" "$out/lib/zdoom/$i"
+    done
+    mkdir -p $out/bin
+    ln -s $out/lib/zdoom/zdoom $out/bin/zdoom
+  '';
+
+  meta = with lib; {
+    homepage = "http://zdoom.org/";
+    description = "Enhanced port of the official DOOM source code";
+    # Doom source license, MAME license
+    license = licenses.unfreeRedistributable;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ lassulus ];
+  };
+}
+
diff --git a/pkgs/games/doom-ports/zdoom/zdbsp.nix b/pkgs/games/doom-ports/zdoom/zdbsp.nix
new file mode 100644
index 000000000000..d18eb144292f
--- /dev/null
+++ b/pkgs/games/doom-ports/zdoom/zdbsp.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, fetchzip
+, cmake
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zdbsp";
+  version = "1.19";
+
+  src = fetchzip {
+    url = "https://zdoom.org/files/utils/zdbsp/zdbsp-${version}-src.zip";
+    sha256 = "sha256-DTj0jMNurvwRwMbo0L4+IeNlbfIwUbqcG1LKd68C08g=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    zlib
+  ];
+
+  installPhase = ''
+    install -Dm755 zdbsp $out/bin/zdbsp
+  '';
+
+  meta = with lib; {
+    homepage = "https://zdoom.org/wiki/ZDBSP";
+    description = "ZDoom's internal node builder for DOOM maps";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ lassulus siraben ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/games/zdoom/bcc-git.nix b/pkgs/games/zdoom/bcc-git.nix
deleted file mode 100644
index aa3fdeca183a..000000000000
--- a/pkgs/games/zdoom/bcc-git.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchFromGitHub }:
-
-stdenv.mkDerivation {
-  pname = "doom-bcc";
-  version = "unstable-2018-01-04";
-
-  src = fetchFromGitHub {
-    owner = "wormt";
-    repo = "bcc";
-    rev = "d58b44d9f18b28fd732c27113e5607a454506d19";
-    sha256 = "1m83ip40ln61qrvb1fbgaqbld2xip9n3k817lwkk1936pml9zcrq";
-  };
-
-  enableParallelBuilding = true;
-  makeFlags = ["CC=${stdenv.cc.targetPrefix}cc"];
-
-  patches = [ ./bcc-warning-fix.patch ];
-
-  installPhase = ''
-    mkdir -p $out/{bin,lib,share/doc}
-    install -m755 bcc $out/bin/bcc
-    cp -av doc $out/share/doc/bcc
-    cp -av lib $out/lib/bcc
-  '';
-
-  meta = with lib; {
-    description = "Compiler for Doom/Hexen scripts (ACS, BCS)";
-    homepage = "https://github.com/wormt/bcc";
-    license = licenses.mit;
-    maintainers = with maintainers; [ertes];
-  };
-}
diff --git a/pkgs/games/zdoom/bcc-warning-fix.patch b/pkgs/games/zdoom/bcc-warning-fix.patch
deleted file mode 100644
index 4a352cb1e471..000000000000
--- a/pkgs/games/zdoom/bcc-warning-fix.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From c6ac05c96b7908ccd35f3908fc0f13650b0583c0 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Ertugrul=20S=C3=B6ylemez?= <esz@posteo.de>
-Date: Sat, 3 Feb 2018 17:08:54 +0100
-Subject: [PATCH] Remove -Werror
-
----
- Makefile | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/Makefile b/Makefile
-index bbe2c75..3357d2d 100644
---- a/Makefile
-+++ b/Makefile
-@@ -4,7 +4,7 @@ EXE=bcc
- BUILD_DIR=build
- CC=gcc
- INCLUDE=-Isrc -I src/parse
--OPTIONS=-Wall -Werror -Wno-unused -std=c99 -pedantic -Wstrict-aliasing \
-+OPTIONS=-Wall -Wno-unused -std=c99 -pedantic -Wstrict-aliasing \
- 	-Wstrict-aliasing=2 -Wmissing-field-initializers -D_BSD_SOURCE \
- 	-D_DEFAULT_SOURCE $(INCLUDE)
- VERSION_FILE=$(BUILD_DIR)/version.c
--- 
-2.15.1
-
diff --git a/pkgs/games/zdoom/default.nix b/pkgs/games/zdoom/default.nix
deleted file mode 100644
index 3a31f8fdfb5f..000000000000
--- a/pkgs/games/zdoom/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib, stdenv, fetchurl, p7zip, cmake
-, SDL2, openal, fluidsynth, soundfont-fluid, bzip2, zlib, libjpeg, game-music-emu
-, libsndfile, mpg123 }:
-
-stdenv.mkDerivation rec {
-  pname = "zdoom";
-  majorVersion = "2.8";
-  version = "${majorVersion}.1";
-
-  src = fetchurl {
-    url = "https://zdoom.org/files/zdoom/${majorVersion}/zdoom-${version}-src.7z";
-    sha256 = "0453fqrh9l00xwphfxni5qkf9y134n3s1mr1dvi5cbkxcva7j8bq";
-  };
-
-  nativeBuildInputs = [ p7zip cmake ];
-  buildInputs = [
-    SDL2 openal fluidsynth bzip2 zlib libjpeg game-music-emu libsndfile mpg123
-  ];
-
-  cmakeFlags = [
-    "-DFORCE_INTERNAL_GME=OFF"
-    "-DGME_INCLUDE_DIR=${game-music-emu}/include"
-    "-DGME_LIBRARIES=${game-music-emu}/lib/libgme.so"
-  ];
-
-  sourceRoot = ".";
-
-  NIX_CFLAGS_LINK = [ "-lopenal" "-lfluidsynth" ];
-
-  preConfigure = ''
-    sed -i \
-      -e "s@/usr/share/sounds/sf2/@${soundfont-fluid}/share/soundfonts/@g" \
-      -e "s@FluidR3_GM.sf2@FluidR3_GM2-2.sf2@g" \
-      src/sound/music_fluidsynth_mididevice.cpp
-  '';
-
-  installPhase = ''
-    install -Dm755 zdoom "$out/lib/zdoom/zdoom"
-    for i in *.pk3; do
-      install -Dm644 "$i" "$out/lib/zdoom/$i"
-    done
-    mkdir -p $out/bin
-    ln -s $out/lib/zdoom/zdoom $out/bin/zdoom
-  '';
-
-  meta = with lib; {
-    homepage = "http://zdoom.org/";
-    description = "Enhanced port of the official DOOM source code";
-    # Doom source license, MAME license
-    license = licenses.unfreeRedistributable;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ lassulus ];
-  };
-}
-
diff --git a/pkgs/games/zdoom/zdbsp.nix b/pkgs/games/zdoom/zdbsp.nix
deleted file mode 100644
index d18eb144292f..000000000000
--- a/pkgs/games/zdoom/zdbsp.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, stdenv
-, fetchzip
-, cmake
-, zlib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "zdbsp";
-  version = "1.19";
-
-  src = fetchzip {
-    url = "https://zdoom.org/files/utils/zdbsp/zdbsp-${version}-src.zip";
-    sha256 = "sha256-DTj0jMNurvwRwMbo0L4+IeNlbfIwUbqcG1LKd68C08g=";
-    stripRoot = false;
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    zlib
-  ];
-
-  installPhase = ''
-    install -Dm755 zdbsp $out/bin/zdbsp
-  '';
-
-  meta = with lib; {
-    homepage = "https://zdoom.org/wiki/ZDBSP";
-    description = "ZDoom's internal node builder for DOOM maps";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ lassulus siraben ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc2f3b166859..b2f7dc10b3b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35709,8 +35709,6 @@ with pkgs;
 
   colobot = callPackage ../games/colobot { };
 
-  doom-bcc = callPackage ../games/zdoom/bcc-git.nix { };
-
   enigma = callPackage ../games/enigma { };
 
   everspace = callPackage ../games/everspace { };
@@ -35767,6 +35765,12 @@ with pkgs;
 
   fmodex = callPackage ../games/doom-ports/zandronum/fmod.nix { };
 
+  doom-bcc = callPackage ../games/doom-ports/zdoom/bcc-git.nix { };
+
+  zdbsp = callPackage ../games/doom-ports/zdoom/zdbsp.nix { };
+
+  zdoom = callPackage ../games/doom-ports/zdoom { };
+
   ### GAMES/LGAMES
 
   barrage = callPackage ../games/lgames/barrage { };
@@ -36935,10 +36939,6 @@ with pkgs;
 
   zaz = callPackage ../games/zaz { };
 
-  zdbsp = callPackage ../games/zdoom/zdbsp.nix { };
-
-  zdoom = callPackage ../games/zdoom { };
-
   zod = callPackage ../games/zod { };
 
   zoom = callPackage ../games/zoom { };
