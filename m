From: "Joshua Fern" <JoshuaFern@Protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Fixing Formatting
Date: Fri, 31 Dec 2021 13:45:16 +0000
Message-ID: <152936.patch.da65cb4c6cf7@nixpkgs.nixlore.dev>
In-Reply-To: <152936@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936/commits/da65cb4c6cf7e060342835970ca5b15b6d773043
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/citra/base.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
index 2c9fe6924923..eaf02b32a960 100644
--- a/pkgs/misc/emulators/citra/base.nix
+++ b/pkgs/misc/emulators/citra/base.nix
@@ -13,7 +13,7 @@
 , udevSupport      ? stdenv.isLinux,                      udev          ? null
 }:
 
-with lib; 
+with lib;
 let
   cpp-jwt-src = fetchFromGitHub {
     owner = "arun11299";
@@ -81,7 +81,7 @@ in stdenv.mkDerivation {
     "-DCITRA_USE_BUNDLED_FFMPEG=OFF"
     "-DCMAKE_BUILD_TYPE=Release"
     "-DDYNARMIC_ENABLE_CPU_FEATURE_DETECTION=OFF"
-    "-DENABLE_COMPATIBILITY_LIST_DOWNLOAD=OFF" # Sacrifices reproducibility 
+    "-DENABLE_COMPATIBILITY_LIST_DOWNLOAD=OFF" # Sacrifices reproducibility
     "-DCITRA_ENABLE_COMPATIBILITY_REPORTING=ON"
     "-DENABLE_FFMPEG_VIDEO_DUMPER=ON"
     "-DENABLE_QT_TRANSLATION=ON"
@@ -93,7 +93,7 @@ in stdenv.mkDerivation {
     (if onlineSupport  then "-DENABLE_WEB_SERVICE=ON"   else "-DENABLE_WEB_SERVICE=OFF")
   ];
 
-  nativeBuildInputs = [ catch2 cmake ninja pkg-config qttools wrapQtAppsHook 
+  nativeBuildInputs = [ catch2 cmake ninja pkg-config qttools wrapQtAppsHook
     enet fmt inih libressl soundtouch zstd discord-rpc
   ];
   buildInputs = [ boost173 ffmpeg libusb1 qtbase qtdeclarative qtmultimedia rapidjson SDL2
@@ -153,7 +153,7 @@ in stdenv.mkDerivation {
     # Prep inih
     rm -r ./externals/inih/inih
     cp -r ${inih.src} ./externals/inih/inih
-    
+
     # Prep libressl
     rm -r ./externals/libressl
     pushd ./externals
@@ -212,4 +212,4 @@ in stdenv.mkDerivation {
     maintainers = with maintainers; [ joshuafern ];
     platforms = with platforms; linux;
   };
-}
\ No newline at end of file
+}
