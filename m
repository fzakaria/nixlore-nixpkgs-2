From: "Luis" <admin@luiscaldas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] updated srb2 code to use official data files
Date: Thu, 18 Aug 2022 17:53:33 +0000
Message-ID: <187320.patch.ca6585cb43f4@nixpkgs.nixlore.dev>
In-Reply-To: <187320@nixpkgs.nixlore.dev>
References: <187320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187320/commits/ca6585cb43f46056eda069225f70185607fe1bd0
X-GitHub-Login: luis-caldas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also added desktop item and removed a patch
---
 pkgs/games/srb2/default.nix       | 111 ++++++++++++++++++++++--------
 pkgs/games/srb2/wadlocation.patch |  72 -------------------
 2 files changed, 82 insertions(+), 101 deletions(-)
 delete mode 100644 pkgs/games/srb2/wadlocation.patch

diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
index 1a4862904abe..ab4afd027fcd 100644
--- a/pkgs/games/srb2/default.nix
+++ b/pkgs/games/srb2/default.nix
@@ -13,29 +13,76 @@
 , SDL2
 , SDL2_mixer
 , zlib
+, unzip
+, makeWrapper
+, makeDesktopItem
+, customAssets ? false
 }:
 
 let
 
-assets_version = "2.2.5";
+  # Common info
+  mainName = "srb2";
+  version = "2.2.10";
+  owner = "STJr";
+  repo = "SRB2";
+  fixVersion = builtins.replaceStrings ["."] [""] version;
+  description = "Sonic Robo Blast 2 is a 3D Sonic the Hedgehog fangame based on a modified version of Doom Legacy";
 
-assets = fetchurl {
-  url = "https://github.com/mazmazz/SRB2/releases/download/SRB2_assets_220/srb2-${assets_version}-assets.7z";
-  sha256 = "1m9xf3vraq9nipsi09cyvvfa4i37gzfxg970rnqfswd86z9v6v00";
-};
+  # Normal assets found on the official release
+  assets = stdenv.mkDerivation rec {
+    pname = "${mainName}-data";
+    inherit version;
+    nativeBuildInputs = [ unzip ];
+    buildInputs = [ unzip ];
+    src = fetchurl {
+      url = "https://github.com/${owner}/${repo}/releases/download/${repo}_release_${version}/${repo}-v${fixVersion}-Full.zip";
+      sha256 = "sha256-5prFysyG+F7quhRkSjfK2TL31wMbZniS0vm6m/tDfSU=";
+    };
+    sourceRoot = ".";
+    installPhase = ''
+      mkdir -p $out/share/srb2
+      cp -r *pk3 *dta *dat models/ $out/share/srb2/
+    '';
+  };
 
-assets_optional = fetchurl {
-  url = "https://github.com/mazmazz/SRB2/releases/download/SRB2_assets_220/srb2-${assets_version}-optional-assets.7z";
-  sha256 = "1j29jrd0r1k2bb11wyyl6yv9b90s2i6jhrslnh77qkrhrwnwcdz4";
-};
+  # Custom assets from mazmazz
+  mVersion = "2.2.5";
+  mAssets = {
+    main = fetchurl {
+      url = "https://github.com/mazmazz/SRB2/releases/download/SRB2_assets_220/srb2-${mVersion}-assets.7z";
+      sha256 = "1m9xf3vraq9nipsi09cyvvfa4i37gzfxg970rnqfswd86z9v6v00";
+    };
+    optional = fetchurl {
+      url = "https://github.com/mazmazz/SRB2/releases/download/SRB2_assets_220/srb2-${mVersion}-optional-assets.7z";
+      sha256 = "1j29jrd0r1k2bb11wyyl6yv9b90s2i6jhrslnh77qkrhrwnwcdz4";
+    };
+  };
+  mazmazzAssets = stdenv.mkDerivation rec {
+    pname = "${mainName}-mazmazz-data";
+    version = mVersion;
+    nativeBuildInputs = [ p7zip ];
+    buildInputs = [ p7zip ];
+    srcs = [ mAssets.main mAssets.optional ];
+    unpackPhase = ''
+      7z x "${mAssets.main}"
+      7z x "${mAssets.optional}"
+    '';
+    installPhase = ''
+      mkdir -p $out/share/srb2
+      cp -r * $out/share/srb2
+    '';
+  };
 
 in stdenv.mkDerivation rec {
-  pname = "srb2";
-  version = "2.2.10";
+
+  pname = mainName;
+  inherit version;
+
+  chosenAsset = if customAssets then mazmazzAssets else assets;
 
   src = fetchFromGitHub {
-    owner = "STJr";
-    repo = "SRB2";
+    inherit owner repo;
     rev = "SRB2_release_${version}";
     sha256 = "03388n094d2yr5si6ngnggbqhm8b2l0s0qvfnkz49li9bd6a81gg";
   };
@@ -54,40 +101,46 @@ in stdenv.mkDerivation rec {
     SDL2
     SDL2_mixer
     zlib
+    makeWrapper
   ];
 
   cmakeFlags = [
-    "-DSRB2_ASSET_DIRECTORY=/build/source/assets"
+    "-DSRB2_ASSET_DIRECTORY=${chosenAsset}/share/srb2"
     "-DGME_INCLUDE_DIR=${libgme}/include"
     "-DOPENMPT_INCLUDE_DIR=${libopenmpt.dev}/include"
     "-DSDL2_MIXER_INCLUDE_DIR=${SDL2_mixer}/include/SDL2"
     "-DSDL2_INCLUDE_DIR=${SDL2.dev}/include/SDL2"
   ];
 
-  patches = [
-    ./wadlocation.patch
-  ];
+  # Desktop icon
+  desktopLink = makeDesktopItem rec {
+    name = "Sonic Robo Blast 2";
+    exec = mainName;
+    icon = mainName;
+    comment = description;
+    desktopName = name;
+    genericName = name;
+    categories = [ "Game" ];
+  };
 
-  postPatch = ''
-    substituteInPlace src/sdl/i_system.c \
-        --replace '@wadlocation@' $out
-  '';
+  installPhase = ''
+    mkdir -p $out/bin $out/share $out/share/applications $out/share/pixmaps $out/share/icons
 
-  preConfigure = ''
-    7z x ${assets} -o"/build/source/assets" -aos
-    7z x ${assets_optional} -o"/build/source/assets" -aos
-  '';
+    ln -s ${desktopLink}/share/applications/* $out/share/applications
+
+    cp /build/source/srb2.png $out/share/pixmaps/.
+    cp /build/source/srb2.png $out/share/icons/.
 
-  postInstall = ''
-    mkdir $out/bin
-    mv $out/lsdlsrb2-${version} $out/bin/srb2
+    cp bin/lsdlsrb2-${version} $out/bin/srb2
+    wrapProgram $out/bin/srb2 --set SRB2WADDIR "${chosenAsset}/share/srb2"
   '';
 
   meta = with lib; {
-    description = "Sonic Robo Blast 2 is a 3D Sonic the Hedgehog fangame based on a modified version of Doom Legacy";
+    inherit description;
     homepage = "https://www.srb2.org/";
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ zeratax ];
   };
+
 }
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
