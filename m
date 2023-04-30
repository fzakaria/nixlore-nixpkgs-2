From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vcmi: 1.1.1 -> 1.2.1
Date: Sun, 30 Apr 2023 22:40:16 +0000
Message-ID: <229193.patch.be3a867936d6@nixpkgs.nixlore.dev>
In-Reply-To: <229193@nixpkgs.nixlore.dev>
References: <229193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229193/commits/be3a867936d6f4b9872e1bb8902e8d237173270f
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vcmi/default.nix | 37 ++++++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/games/vcmi/default.nix b/pkgs/games/vcmi/default.nix
index 632d4fe7f2d8..abd0551081fd 100644
--- a/pkgs/games/vcmi/default.nix
+++ b/pkgs/games/vcmi/default.nix
@@ -8,6 +8,7 @@
 , boost
 , cmake
 , ffmpeg
+, fuzzylite
 , innoextract
 , luajit
 , minizip
@@ -15,7 +16,9 @@
 , pkg-config
 , python3
 , qtbase
+, qttools
 , tbb
+, unshield
 , wrapQtAppsHook
 , zlib
 , testers
@@ -24,21 +27,16 @@
 
 stdenv.mkDerivation rec {
   pname = "vcmi";
-  version = "1.1.1";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "vcmi";
     repo = "vcmi";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-/BHpAXOCLi6d0+/uE79g8p6YO1swizItAwVlPVf/nkQ=";
+    hash = "sha256-F1g3ric23jKetl5aBG5NRpT4LnGXhBKZmGp2hg6Io9s=";
   };
 
-  postPatch = ''
-    substituteInPlace Version.cpp.in \
-      --subst-var-by GIT_SHA1 "0000000";
-  '';
-
   nativeBuildInputs = [
     cmake
     ninja
@@ -54,21 +52,24 @@ stdenv.mkDerivation rec {
     SDL2_ttf
     boost
     ffmpeg
+    fuzzylite
     luajit
     minizip
     qtbase
+    qttools
     tbb
     zlib
   ];
 
   cmakeFlags = [
-    "-DENABLE_TEST:BOOL=NO"
-    "-DENABLE_PCH:BOOL=NO"
-    # Make libvcmi.so discoverable in a non-standard location.
-    "-DCMAKE_INSTALL_RPATH:STRING=${placeholder "out"}/lib/vcmi"
-    # Upstream assumes relative value while Nixpkgs passes absolute.
-    # Both should be allowed: https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html
-    # Meanwhile work it around by passing a relative value.
+    "-DENABLE_LUA:BOOL=ON"
+    "-DENABLE_ERM:BOOL=ON"
+    "-DENABLE_GITVERSION:BOOL=OFF"
+    "-DENABLE_PCH:BOOL=OFF"
+    "-DENABLE_TEST:BOOL=OFF"
+    "-DFORCE_BUNDLED_MINIZIP:BOOL=OFF"
+    "-DFORCE_BUNDLED_FL:BOOL=OFF"
+    "-DCMAKE_INSTALL_RPATH:STRING=$out/lib/vcmi"
     "-DCMAKE_INSTALL_BINDIR:STRING=bin"
     "-DCMAKE_INSTALL_LIBDIR:STRING=lib"
     "-DCMAKE_INSTALL_DATAROOTDIR:STRING=share"
@@ -76,9 +77,11 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     wrapProgram $out/bin/vcmibuilder \
-      --prefix PATH : "${lib.makeBinPath [ innoextract ]}"
+      --prefix PATH : "${lib.makeBinPath [ innoextract ffmpeg unshield ]}"
   '';
 
+  doCheck = true;
+
   passthru.tests.version = testers.testVersion {
     package = vcmi;
     command = ''
@@ -88,12 +91,12 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    description = "Open-source engine for Heroes of Might and Magic III";
+    description = "An open-source engine for Heroes of Might and Magic III";
     homepage = "https://vcmi.eu";
     changelog = "https://github.com/vcmi/vcmi/blob/${src.rev}/ChangeLog";
     license = with licenses; [ gpl2Only cc-by-sa-40 ];
     maintainers = with maintainers; [ azahi ];
     platforms = platforms.linux;
-    mainProgram = "vcmiclient";
+    mainProgram = "vcmilauncher";
   };
 }
