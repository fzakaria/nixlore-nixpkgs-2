From: "Luis" <admin@luiscaldas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] applied suggestions from code review
Date: Thu, 18 Aug 2022 17:53:35 +0000
Message-ID: <187320.patch.fb1827e32ae1@nixpkgs.nixlore.dev>
In-Reply-To: <187320@nixpkgs.nixlore.dev>
References: <187320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187320/commits/fb1827e32ae1315954746ad31096a452d08a7431
X-GitHub-Login: luis-caldas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/srb2/default.nix           | 86 +++++++++++++--------------
 pkgs/games/srb2kart/default.nix       | 55 ++++++++---------
 pkgs/games/srb2kart/wadlocation.patch | 61 -------------------
 3 files changed, 67 insertions(+), 135 deletions(-)
 delete mode 100644 pkgs/games/srb2kart/wadlocation.patch

diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
index ab4afd027fcd..062241339538 100644
--- a/pkgs/games/srb2/default.nix
+++ b/pkgs/games/srb2/default.nix
@@ -16,27 +16,21 @@
 , unzip
 , makeWrapper
 , makeDesktopItem
+, copyDesktopItems
 , customAssets ? false
 }:
 
 let
 
-  # Common info
-  mainName = "srb2";
   version = "2.2.10";
-  owner = "STJr";
-  repo = "SRB2";
-  fixVersion = builtins.replaceStrings ["."] [""] version;
-  description = "Sonic Robo Blast 2 is a 3D Sonic the Hedgehog fangame based on a modified version of Doom Legacy";
 
   # Normal assets found on the official release
   assets = stdenv.mkDerivation rec {
-    pname = "${mainName}-data";
+    pname = "srb2kart-data";
     inherit version;
     nativeBuildInputs = [ unzip ];
-    buildInputs = [ unzip ];
     src = fetchurl {
-      url = "https://github.com/${owner}/${repo}/releases/download/${repo}_release_${version}/${repo}-v${fixVersion}-Full.zip";
+      url = "https://github.com/STJr/SRB2/releases/download/SRB2_release_${version}/SRB2-v${lib.replaceStrings ["."] [""] version}-Full.zip";
       sha256 = "sha256-5prFysyG+F7quhRkSjfK2TL31wMbZniS0vm6m/tDfSU=";
     };
     sourceRoot = ".";
@@ -47,26 +41,24 @@ let
   };
 
   # Custom assets from mazmazz
-  mVersion = "2.2.5";
-  mAssets = {
-    main = fetchurl {
-      url = "https://github.com/mazmazz/SRB2/releases/download/SRB2_assets_220/srb2-${mVersion}-assets.7z";
-      sha256 = "1m9xf3vraq9nipsi09cyvvfa4i37gzfxg970rnqfswd86z9v6v00";
-    };
-    optional = fetchurl {
-      url = "https://github.com/mazmazz/SRB2/releases/download/SRB2_assets_220/srb2-${mVersion}-optional-assets.7z";
-      sha256 = "1j29jrd0r1k2bb11wyyl6yv9b90s2i6jhrslnh77qkrhrwnwcdz4";
-    };
-  };
   mazmazzAssets = stdenv.mkDerivation rec {
-    pname = "${mainName}-mazmazz-data";
-    version = mVersion;
+    pname = "srb2-mazmazz-data";
+    version = "2.2.5";
     nativeBuildInputs = [ p7zip ];
-    buildInputs = [ p7zip ];
-    srcs = [ mAssets.main mAssets.optional ];
-    unpackPhase = ''
-      7z x "${mAssets.main}"
-      7z x "${mAssets.optional}"
+    unpackPhase = let
+      mazmazzAssetsPacks = {
+        main = fetchurl {
+          url = "https://github.com/mazmazz/SRB2/releases/download/SRB2_assets_220/srb2-${version}-assets.7z";
+          sha256 = "1m9xf3vraq9nipsi09cyvvfa4i37gzfxg970rnqfswd86z9v6v00";
+        };
+        optional = fetchurl {
+          url = "https://github.com/mazmazz/SRB2/releases/download/SRB2_assets_220/srb2-${version}-optional-assets.7z";
+          sha256 = "1j29jrd0r1k2bb11wyyl6yv9b90s2i6jhrslnh77qkrhrwnwcdz4";
+        };
+      };
+    in ''
+      7z x "${mazmazzAssetsPacks.main}"
+      7z x "${mazmazzAssetsPacks.optional}"
     '';
     installPhase = ''
       mkdir -p $out/share/srb2
@@ -76,13 +68,14 @@ let
 
 in stdenv.mkDerivation rec {
 
-  pname = mainName;
+  pname = "srb2";
   inherit version;
 
   chosenAsset = if customAssets then mazmazzAssets else assets;
 
   src = fetchFromGitHub {
-    inherit owner repo;
+    owner = "STJr";
+    repo = "SRB2";
     rev = "SRB2_release_${version}";
     sha256 = "03388n094d2yr5si6ngnggbqhm8b2l0s0qvfnkz49li9bd6a81gg";
   };
@@ -91,6 +84,8 @@ in stdenv.mkDerivation rec {
     cmake
     nasm
     p7zip
+    makeWrapper
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -101,7 +96,6 @@ in stdenv.mkDerivation rec {
     SDL2
     SDL2_mixer
     zlib
-    makeWrapper
   ];
 
   cmakeFlags = [
@@ -113,34 +107,36 @@ in stdenv.mkDerivation rec {
   ];
 
   # Desktop icon
-  desktopLink = makeDesktopItem rec {
-    name = "Sonic Robo Blast 2";
-    exec = mainName;
-    icon = mainName;
-    comment = description;
-    desktopName = name;
-    genericName = name;
-    categories = [ "Game" ];
-  };
+  desktopItems = [
+    (makeDesktopItem rec {
+      name = "Sonic Robo Blast 2";
+      exec = pname;
+      icon = pname;
+      comment = meta.description;
+      desktopName = name;
+      genericName = name;
+      categories = [ "Game" ];
+    })
+  ];
 
   installPhase = ''
-    mkdir -p $out/bin $out/share $out/share/applications $out/share/pixmaps $out/share/icons
+    mkdir -p $out/bin $out/share/applications $out/share/pixmaps $out/share/icons
 
-    ln -s ${desktopLink}/share/applications/* $out/share/applications
+    copyDesktopItems
 
-    cp /build/source/srb2.png $out/share/pixmaps/.
-    cp /build/source/srb2.png $out/share/icons/.
+    cp ../srb2.png $out/share/pixmaps/.
+    cp ../srb2.png $out/share/icons/.
 
     cp bin/lsdlsrb2-${version} $out/bin/srb2
     wrapProgram $out/bin/srb2 --set SRB2WADDIR "${chosenAsset}/share/srb2"
   '';
 
   meta = with lib; {
-    inherit description;
+    description = "Sonic Robo Blast 2 is a 3D Sonic the Hedgehog fangame based on a modified version of Doom Legacy";
     homepage = "https://www.srb2.org/";
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ zeratax ];
   };
 
-}
+}
\ No newline at end of file
diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
index 33926ba9659d..e9042cd3811e 100644
--- a/pkgs/games/srb2kart/default.nix
+++ b/pkgs/games/srb2kart/default.nix
@@ -15,30 +15,23 @@
 , p7zip
 , makeWrapper
 , makeDesktopItem
+, copyDesktopItems
 }:
 
 let
 
-  # Common info
-  mainName = "srb2kart";
   version = "1.3";
-  owner = "STJr";
-  repo = "Kart-Public";
-  fixVersion = builtins.replaceStrings ["."] [""] version;
-  description = "SRB2Kart is a classic styled kart racer";
 
-  # Normal assets found on the official release
   assets = stdenv.mkDerivation rec {
-    pname = "${mainName}-data";
+    pname = "srb2kart-data";
     inherit version;
     nativeBuildInputs = [ p7zip ];
-    buildInputs = [ p7zip ];
     src = fetchurl {
-      url = "https://github.com/${owner}/${repo}/releases/download/v${version}/srb2kart-v${fixVersion}-Installer.exe";
+      url = "https://github.com/STJr/Kart-Public/releases/download/v${version}/srb2kart-v${builtins.replaceStrings ["."] [""] version}-Installer.exe";
       sha256 = "0bk36y7wf6xfdg6j0b8qvk8671hagikzdp5nlfqg478zrj0qf6cs";
     };
     unpackPhase = ''
-      7z -y x "''${src}"
+      7z -y x "$src"
     '';
     sourceRoot = ".";
     installPhase = ''
@@ -49,11 +42,12 @@ let
 
 in stdenv.mkDerivation rec {
 
-  pname = mainName;
+  pname = "srb2kart";
   inherit version;
 
   src = fetchFromGitHub {
-    inherit owner repo;
+    owner = "STJr";
+    repo = "Kart-Public";
     rev = "v${version}";
     sha256 = "131g9bmc9ihvz0klsc3yzd0pnkhx3mz1vzm8y7nrrsgdz5278y49";
   };
@@ -62,6 +56,8 @@ in stdenv.mkDerivation rec {
     cmake
     nasm
     unzip
+    makeWrapper
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -71,7 +67,6 @@ in stdenv.mkDerivation rec {
     SDL2
     SDL2_mixer
     zlib
-    makeWrapper
   ];
 
   cmakeFlags = [
@@ -82,33 +77,35 @@ in stdenv.mkDerivation rec {
   ];
 
   # Desktop icon
-  desktopLink = makeDesktopItem rec {
-    name = "Sonic Robo Blast 2 Kart";
-    exec = mainName;
-    icon = mainName;
-    comment = description;
-    desktopName = name;
-    genericName = name;
-    categories = [ "Game" ];
-  };
+  desktopItems = [
+    (makeDesktopItem rec {
+      name = "Sonic Robo Blast 2 Kart";
+      exec = pname;
+      icon = pname;
+      comment = meta.description;
+      desktopName = name;
+      genericName = name;
+      categories = [ "Game" ];
+    })
+  ];
 
   installPhase = ''
-    mkdir -p $out/bin $out/share $out/share/applications $out/share/pixmaps $out/share/icons
+    mkdir -p $out/bin $out/share/applications $out/share/pixmaps $out/share/icons
 
-    ln -s ${desktopLink}/share/applications/* $out/share/applications
+    copyDesktopItems
 
-    cp /build/source/srb2.png $out/share/pixmaps/srb2kart.png
-    cp /build/source/srb2.png $out/share/icons/srb2kart.png
+    cp ../srb2.png $out/share/pixmaps/srb2kart.png
+    cp ../srb2.png $out/share/icons/srb2kart.png
 
     cp bin/srb2kart-${version} $out/bin/srb2kart
     wrapProgram $out/bin/srb2kart --set SRB2WADDIR "${assets}/share/srb2kart"
   '';
 
   meta = with lib; {
-    inherit description;
+    description = "SRB2Kart is a classic styled kart racer";
     homepage = "https://mb.srb2.org/threads/srb2kart.25868/";
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ viric ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/games/srb2kart/wadlocation.patch b/pkgs/games/srb2kart/wadlocation.patch
deleted file mode 100644
index 1923cda041d2..000000000000
--- a/pkgs/games/srb2kart/wadlocation.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-diff --git a/src/sdl/i_system.c b/src/sdl/i_system.c
-index 51f708d0..c4d971f7 100644
---- a/src/sdl/i_system.c
-+++ b/src/sdl/i_system.c
-@@ -139,7 +139,7 @@ typedef LPVOID (WINAPI *p_MapViewOfFile) (HANDLE, DWORD, DWORD, DWORD, SIZE_T);
- 
- // Locations for searching the srb2.srb
- #if defined (__unix__) || defined(__APPLE__) || defined (UNIXCOMMON)
--#define DEFAULTWADLOCATION1 "/usr/local/share/games/SRB2Kart"
-+#define DEFAULTWADLOCATION1 "@wadlocation@"
- #define DEFAULTWADLOCATION2 "/usr/local/games/SRB2Kart"
- #define DEFAULTWADLOCATION3 "/usr/share/games/SRB2Kart"
- #define DEFAULTWADLOCATION4 "/usr/games/SRB2Kart"
-@@ -3646,47 +3646,6 @@ static const char *locateWad(void)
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
--#ifdef DEFAULTDIR
--	I_OutputMsg(",HOME/" DEFAULTDIR);
--	// examine user jart directory
--	if ((envstr = I_GetEnv("HOME")) != NULL)
--	{
--		sprintf(returnWadPath, "%s" PATHSEP DEFAULTDIR, envstr);
--		if (isWadPathOk(returnWadPath))
--			return returnWadPath;
--	}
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
--
- 	// examine default dirs
- #ifdef DEFAULTWADLOCATION1
- 	I_OutputMsg(","DEFAULTWADLOCATION1);
