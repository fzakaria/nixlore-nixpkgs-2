From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroic-unwrapped: init at 2.4.0
Date: Sat, 20 Aug 2022 19:36:49 +0000
Message-ID: <187631.patch.3b6040afae3a@nixpkgs.nixlore.dev>
In-Reply-To: <187631@nixpkgs.nixlore.dev>
References: <187631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187631/commits/3b6040afae3add63200a8a4c7d6f515fb1552ed7
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/heroic/default.nix   | 43 ++++++++++++++++++---------------
 pkgs/top-level/all-packages.nix |  2 +-
 2 files changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
index 044d159cde1d..e25fb153c470 100644
--- a/pkgs/games/heroic/default.nix
+++ b/pkgs/games/heroic/default.nix
@@ -1,32 +1,35 @@
-{ lib, fetchurl, appimageTools }:
+{ lib
+, stdenv
+, fetchurl
+, makeWrapper
+, electron
+}:
+
+stdenv.mkDerivation rec {
+  pname = "heroic-unwrapped";
+  version = "2.4.0";
 
-let
-  pname = "heroic";
-  version = "2.2.6";
-  name = "${pname}-${version}";
   src = fetchurl {
-    url = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/download/v${version}/Heroic-${version}.AppImage";
-    sha256 = "sha256-kL30/G4DpDPwGN7PvbWest7TcgL4Rd1c2OM4nRCT3bg=";
+    url = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/download/v${version}/heroic-${version}.tar.xz";
+    sha256 = "sha256-KX1NyqpCX0hQfdEBF334I0yhH47He7KFIZSKeyak+ZU=";
   };
-  appimageContents = appimageTools.extractType2 { inherit name src; };
 
-in
-appimageTools.wrapType2 {
-  inherit name src;
+  nativeBuildInputs = [
+    makeWrapper
+  ];
 
-  extraInstallCommands = ''
-    mv $out/bin/${name} $out/bin/${pname}
+  installPhase = ''
+    runHook preInstall
 
-    mkdir -p $out/share/${pname}
-    cp -a ${appimageContents}/locales $out/share/${pname}
-    cp -a ${appimageContents}/resources $out/share/${pname}
+    mkdir -p $out/share/Heroic
 
-    install -m 444 -D ${appimageContents}/heroic.desktop -t $out/share/applications
+    cp -r locales $out/share/Heroic
+    cp -r resources $out/share/Heroic
 
-    cp -a ${appimageContents}/usr/share/icons $out/share/
+    makeWrapper ${electron}/bin/electron $out/bin/heroic \
+      --add-flags $out/share/Heroic/resources/app.asar
 
-    substituteInPlace $out/share/applications/heroic.desktop \
-      --replace 'Exec=AppRun' 'Exec=heroic'
+    runHook postInstall
   '';
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cf743a4a780..51d7b0ef14e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32399,7 +32399,7 @@ with pkgs;
 
   gotypist = callPackage ../games/gotypist { };
 
-  heroic = callPackage ../games/heroic { };
+  heroic-unwrapped = callPackage ../games/heroic { };
 
   julius = callPackage ../games/julius { };
 
