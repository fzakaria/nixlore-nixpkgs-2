From: "Luis" <admin@luiscaldas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] added desktop item to srb2kart
Date: Thu, 18 Aug 2022 17:53:34 +0000
Message-ID: <187320.patch.0f6d542f5ff5@nixpkgs.nixlore.dev>
In-Reply-To: <187320@nixpkgs.nixlore.dev>
References: <187320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187320/commits/0f6d542f5ff54df9074b24acd32aac9242fd42c1
X-GitHub-Login: luis-caldas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/srb2kart/default.nix | 84 +++++++++++++++++++++------------
 1 file changed, 55 insertions(+), 29 deletions(-)

diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
index 62f2915098de..33926ba9659d 100644
--- a/pkgs/games/srb2kart/default.nix
+++ b/pkgs/games/srb2kart/default.nix
@@ -12,25 +12,49 @@
 , SDL2
 , SDL2_mixer
 , zlib
+, p7zip
+, makeWrapper
+, makeDesktopItem
 }:
 
 let
 
-release_tag = "v1.3";
+  # Common info
+  mainName = "srb2kart";
+  version = "1.3";
+  owner = "STJr";
+  repo = "Kart-Public";
+  fixVersion = builtins.replaceStrings ["."] [""] version;
+  description = "SRB2Kart is a classic styled kart racer";
 
-installer = fetchurl {
-  url = "https://github.com/STJr/Kart-Public/releases/download/${release_tag}/srb2kart-v13-Installer.exe";
-  sha256 = "0bk36y7wf6xfdg6j0b8qvk8671hagikzdp5nlfqg478zrj0qf6cs";
-};
+  # Normal assets found on the official release
+  assets = stdenv.mkDerivation rec {
+    pname = "${mainName}-data";
+    inherit version;
+    nativeBuildInputs = [ p7zip ];
+    buildInputs = [ p7zip ];
+    src = fetchurl {
+      url = "https://github.com/${owner}/${repo}/releases/download/v${version}/srb2kart-v${fixVersion}-Installer.exe";
+      sha256 = "0bk36y7wf6xfdg6j0b8qvk8671hagikzdp5nlfqg478zrj0qf6cs";
+    };
+    unpackPhase = ''
+      7z -y x "''${src}"
+    '';
+    sourceRoot = ".";
+    installPhase = ''
+      mkdir -p $out/share/srb2kart
+      cp -r mdls/ *.kart *.dat *.pdf *.srb $out/share/srb2kart/
+    '';
+  };
 
 in stdenv.mkDerivation rec {
-  pname = "srb2kart";
-  version = "1.3.0";
+
+  pname = mainName;
+  inherit version;
 
   src = fetchFromGitHub {
-    owner = "STJr";
-    repo = "Kart-Public";
-    rev = release_tag;
+    inherit owner repo;
+    rev = "v${version}";
     sha256 = "131g9bmc9ihvz0klsc3yzd0pnkhx3mz1vzm8y7nrrsgdz5278y49";
   };
 
@@ -47,39 +71,41 @@ in stdenv.mkDerivation rec {
     SDL2
     SDL2_mixer
     zlib
+    makeWrapper
   ];
 
   cmakeFlags = [
-    #"-DSRB2_ASSET_DIRECTORY=/build/source/assets"
+    "-DSRB2_ASSET_DIRECTORY=${assets}/share/srb2kart"
     "-DGME_INCLUDE_DIR=${libgme}/include"
     "-DSDL2_MIXER_INCLUDE_DIR=${SDL2_mixer}/include/SDL2"
     "-DSDL2_INCLUDE_DIR=${SDL2.dev}/include/SDL2"
   ];
 
-  patches = [
-    ./wadlocation.patch
-  ];
+  # Desktop icon
+  desktopLink = makeDesktopItem rec {
+    name = "Sonic Robo Blast 2 Kart";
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
-    mkdir assets/installer
-    pushd assets/installer
-    unzip ${installer} "*.kart" srb2.srb
-    popd
-  '';
+    ln -s ${desktopLink}/share/applications/* $out/share/applications
+
+    cp /build/source/srb2.png $out/share/pixmaps/srb2kart.png
+    cp /build/source/srb2.png $out/share/icons/srb2kart.png
 
-  postInstall = ''
-    mkdir -p $out/bin $out/share/games/SRB2Kart
-    mv $out/srb2kart* $out/bin/
-    mv $out/*.kart $out/share/games/SRB2Kart
+    cp bin/srb2kart-${version} $out/bin/srb2kart
+    wrapProgram $out/bin/srb2kart --set SRB2WADDIR "${assets}/share/srb2kart"
   '';
 
   meta = with lib; {
-    description = "SRB2Kart is a classic styled kart racer";
+    inherit description;
     homepage = "https://mb.srb2.org/threads/srb2kart.25868/";
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
