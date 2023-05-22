From: "pinkcreeper100" <35699052+pinkcreeper100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update srb2
Date: Mon, 22 May 2023 18:19:37 +0000
Message-ID: <233467.patch.f9a5ae39c0a0@nixpkgs.nixlore.dev>
In-Reply-To: <233467@nixpkgs.nixlore.dev>
References: <233467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233467/commits/f9a5ae39c0a0e2b9ee2bcb9a7502654b26ad74a7
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

placeholder commit
---
 pkgs/games/srb2/default.nix       | 177 ++++++++++++++++--------------
 pkgs/games/srb2/wadlocation.patch |  72 ------------
 2 files changed, 95 insertions(+), 154 deletions(-)
 delete mode 100644 pkgs/games/srb2/wadlocation.patch

diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
index 26bc4eae96c9..c219643d8749 100644
--- a/pkgs/games/srb2/default.nix
+++ b/pkgs/games/srb2/default.nix
@@ -1,93 +1,106 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchFromGitHub
-, substituteAll
-, cmake
-, curl
-, nasm
-, libopenmpt
-, p7zip
-, game-music-emu
-, libpng
-, SDL2
-, SDL2_mixer
-, zlib
-}:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  nasm,
+  libopenmpt,
+  p7zip,
+  libgme,
+  libpng,
+  SDL2,
+  SDL2_mixer,
+  zlib,
+  unzip,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+}: let
+  version = "2.2.11";
 
-let
-
-assets_version = "2.2.5";
-
-assets = fetchurl {
-  url = "https://github.com/mazmazz/SRB2/releases/download/SRB2_assets_220/srb2-${assets_version}-assets.7z";
-  sha256 = "1m9xf3vraq9nipsi09cyvvfa4i37gzfxg970rnqfswd86z9v6v00";
-};
-
-assets_optional = fetchurl {
-  url = "https://github.com/mazmazz/SRB2/releases/download/SRB2_assets_220/srb2-${assets_version}-optional-assets.7z";
-  sha256 = "1j29jrd0r1k2bb11wyyl6yv9b90s2i6jhrslnh77qkrhrwnwcdz4";
-};
+  assets = stdenv.mkDerivation rec {
+    pname = "srb2-data";
+    inherit version;
+    nativeBuildInputs = [unzip];
+    src = fetchurl {
+      url = "https://github.com/STJr/SRB2/releases/download/SRB2_release_${version}/SRB2-v${lib.replaceStrings ["."] [""] version}-Full.zip";
+      sha256 = "sha256-KsJIkCczD/HyIwEy5dI3zsHbWFCMBaCoCHizfupFoWM=";
+    };
+    sourceRoot = ".";
+    installPhase = ''
+      mkdir -p $out/share/srb2
+      cp -r *pk3 *dta *dat models/ $out/share/srb2/
+    '';
+  };
+in
+  stdenv.mkDerivation rec {
+    pname = "srb2";
+    inherit version;
 
-in stdenv.mkDerivation rec {
-  pname = "srb2";
-  version = "2.2.10";
+    src = fetchFromGitHub {
+      owner = "STJr";
+      repo = "SRB2";
+      rev = "SRB2_release_${version}";
+      sha256 = "sha256-tyiXivJWjNnL+4YynUV6k6iaMs8o9HkHrp+qFj2+qvQ=";
+    };
 
-  src = fetchFromGitHub {
-    owner = "STJr";
-    repo = "SRB2";
-    rev = "SRB2_release_${version}";
-    sha256 = "03388n094d2yr5si6ngnggbqhm8b2l0s0qvfnkz49li9bd6a81gg";
-  };
+    nativeBuildInputs = [
+      cmake
+      nasm
+      p7zip
+      makeWrapper
+      copyDesktopItems
+    ];
 
-  nativeBuildInputs = [
-    cmake
-    nasm
-    p7zip
-  ];
+    buildInputs = [
+      curl
+      libgme
+      libpng
+      libopenmpt
+      SDL2
+      SDL2_mixer
+      zlib
+    ];
 
-  buildInputs = [
-    curl
-    game-music-emu
-    libpng
-    libopenmpt
-    SDL2
-    SDL2_mixer
-    zlib
-  ];
+    cmakeFlags = [
+      "-DSRB2_ASSET_DIRECTORY=${assets}/share/srb2"
+      "-DGME_INCLUDE_DIR=${libgme}/include"
+      "-DOPENMPT_INCLUDE_DIR=${libopenmpt.dev}/include"
+      "-DSDL2_MIXER_INCLUDE_DIR=${SDL2_mixer}/include/SDL2"
+      "-DSDL2_INCLUDE_DIR=${SDL2.dev}/include/SDL2"
+    ];
 
-  cmakeFlags = [
-    "-DSRB2_ASSET_DIRECTORY=/build/source/assets"
-    "-DGME_INCLUDE_DIR=${game-music-emu}/include"
-    "-DOPENMPT_INCLUDE_DIR=${libopenmpt.dev}/include"
-    "-DSDL2_MIXER_INCLUDE_DIR=${lib.getDev SDL2_mixer}/include/SDL2"
-    "-DSDL2_INCLUDE_DIR=${lib.getDev SDL2}/include/SDL2"
-  ];
+    desktopItems = [
+      (makeDesktopItem rec {
+        name = "Sonic Robo Blast 2";
+        exec = pname;
+        icon = pname;
+        comment = meta.description;
+        desktopName = name;
+        genericName = name;
+        categories = ["Game"];
+      })
+    ];
 
-  patches = [
-    ./wadlocation.patch
-  ];
+    installPhase = ''
+      mkdir -p $out/bin $out/share/applications $out/share/pixmaps $out/share/icons
 
-  postPatch = ''
-    substituteInPlace src/sdl/i_system.c \
-        --replace '@wadlocation@' $out
-  '';
+      copyDesktopItems
 
-  preConfigure = ''
-    7z x ${assets} -o"/build/source/assets" -aos
-    7z x ${assets_optional} -o"/build/source/assets" -aos
-  '';
+      cp ../srb2.png $out/share/pixmaps/.
+      cp ../srb2.png $out/share/icons/.
 
-  postInstall = ''
-    mkdir $out/bin
-    mv $out/lsdlsrb2-${version} $out/bin/srb2
-  '';
+      cp bin/lsdlsrb2-${version} $out/bin/srb2
+      wrapProgram $out/bin/srb2 --set SRB2WADDIR "${assets}/share/srb2"
+    '';
 
-  meta = with lib; {
-    description = "Sonic Robo Blast 2 is a 3D Sonic the Hedgehog fangame based on a modified version of Doom Legacy";
-    homepage = "https://www.srb2.org/";
-    platforms = platforms.linux;
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ zeratax ];
-  };
-}
+    meta = with lib; {
+      description = "Sonic Robo Blast 2 is a 3D Sonic the Hedgehog fangame based on a modified version of Doom Legacy";
+      homepage = "https://www.srb2.org/";
+      platforms = platforms.linux;
+      license = licenses.gpl2Plus;
+      maintainers = with maintainers; [zeratax];
+    };
+  }
diff --git a/pkgs/games/srb2/wadlocation.patch b/pkgs/games/srb2/wadlocation.patch
deleted file mode 100644
index ee3e1111e6f0..000000000000
--- a/pkgs/games/srb2/wadlocation.patch
+++ /dev/null
@@ -1,72 +0,0 @@
-diff --git a/src/sdl/i_system.c b/src/sdl/i_system.c
-index 10c0747bf..861f00728 100644
---- a/src/sdl/i_system.c
-+++ b/src/sdl/i_system.c
-@@ -145,13 +145,7 @@ int TimeFunction(int requested_frequency);
- 
- // Locations for searching the srb2.pk3
- #if defined (__unix__) || defined(__APPLE__) || defined (UNIXCOMMON)
--#define DEFAULTWADLOCATION1 "/usr/local/share/games/SRB2"
--#define DEFAULTWADLOCATION2 "/usr/local/games/SRB2"
--#define DEFAULTWADLOCATION3 "/usr/share/games/SRB2"
--#define DEFAULTWADLOCATION4 "/usr/games/SRB2"
--#define DEFAULTSEARCHPATH1 "/usr/local/games"
--#define DEFAULTSEARCHPATH2 "/usr/games"
--#define DEFAULTSEARCHPATH3 "/usr/local"
-+#define DEFAULTWADLOCATION1 "@wadlocation@"
- #elif defined (_WIN32)
- #define DEFAULTWADLOCATION1 "c:\\games\\srb2"
- #define DEFAULTWADLOCATION2 "\\games\\srb2"
-@@ -2812,34 +2806,6 @@ static const char *locateWad(void)
- 	if (((envstr = I_GetEnv("SRB2WADDIR")) != NULL) && isWadPathOk(envstr))
- 		return envstr;
- 
--#ifndef NOCWD
--	I_OutputMsg(",.");
--	// examine current dir
--	strcpy(returnWadPath, ".");
--	if (isWadPathOk(returnWadPath))
--		return NULL;
--#endif
--
--
--#ifdef CMAKECONFIG
--#ifndef NDEBUG
--	I_OutputMsg(","CMAKE_ASSETS_DIR);
--	strcpy(returnWadPath, CMAKE_ASSETS_DIR);
--	if (isWadPathOk(returnWadPath))
--	{
--		return returnWadPath;
--	}
--#endif
--#endif
--
--#ifdef __APPLE__
--	OSX_GetResourcesPath(returnWadPath);
--	I_OutputMsg(",%s", returnWadPath);
--	if (isWadPathOk(returnWadPath))
--	{
--		return returnWadPath;
--	}
--#endif
- 
- 	// examine default dirs
- #ifdef DEFAULTWADLOCATION1
-@@ -2884,16 +2850,7 @@ static const char *locateWad(void)
- 	if (isWadPathOk(returnWadPath))
- 		return returnWadPath;
- #endif
--#ifndef NOHOME
--	// find in $HOME
--	I_OutputMsg(",HOME");
--	if ((envstr = I_GetEnv("HOME")) != NULL)
--	{
--		WadPath = searchWad(envstr);
--		if (WadPath)
--			return WadPath;
--	}
--#endif
-+
- #ifdef DEFAULTSEARCHPATH1
- 	// find in /usr/local
- 	I_OutputMsg(", in:"DEFAULTSEARCHPATH1);
