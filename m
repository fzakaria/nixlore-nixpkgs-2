From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mediaelch: switch from qt5 to qt6
Date: Sun, 20 Nov 2022 12:53:59 +0000
Message-ID: <202042.patch.dc1b122dd56a@nixpkgs.nixlore.dev>
In-Reply-To: <202042@nixpkgs.nixlore.dev>
References: <202042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202042/commits/dc1b122dd56a8d06ce6e62405ab150cf57927357
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mediaelch/default.nix | 42 ++++++++++++++------
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 31 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
index 2db12da25758..295cab9ca160 100644
--- a/pkgs/applications/misc/mediaelch/default.nix
+++ b/pkgs/applications/misc/mediaelch/default.nix
@@ -1,22 +1,25 @@
 { lib
-, mkDerivation
+, stdenv
 , fetchFromGitHub
 
-, qmake
+, cmake
 , qttools
+, wrapQtAppsHook
 
 , curl
 , ffmpeg
 , libmediainfo
 , libzen
+, qt5compat
 , qtbase
 , qtdeclarative
 , qtmultimedia
 , qtsvg
+, qtwayland
 , quazip
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "mediaelch";
   version = "2.8.18";
 
@@ -28,20 +31,35 @@ mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ qmake qttools ];
-
-  buildInputs = [ curl ffmpeg libmediainfo libzen qtbase qtdeclarative qtmultimedia qtsvg ];
+  nativeBuildInputs = [
+    cmake
+    qttools
+    wrapQtAppsHook
+  ];
 
-  qmakeFlags = [
-    "USE_EXTERN_QUAZIP=${quazip}/include/quazip5"
+  buildInputs = [
+    curl
+    ffmpeg
+    libmediainfo
+    libzen
+    qt5compat
+    qtbase
+    qtdeclarative
+    qtmultimedia
+    qtsvg
+    qtwayland
+    quazip
   ];
 
-  postPatch = ''
-    substituteInPlace MediaElch.pro --replace "/usr" "$out"
-  '';
 
+  cmakeFlags = [
+    "-DDISABLE_UPDATER=ON"
+    "-DUSE_EXTERN_QUAZIP=ON"
+    "-DMEDIAELCH_FORCE_QT6=ON"
+  ];
+
+  # libmediainfo.so.0 is loaded dynamically
   qtWrapperArgs = [
-    # libmediainfo.so.0 is loaded dynamically
     "--prefix LD_LIBRARY_PATH : ${libmediainfo}/lib"
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8733af13fcfa..3d69f2235ad3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30388,7 +30388,7 @@ with pkgs;
 
   media-downloader = callPackage ../applications/video/media-downloader { };
 
-  mediaelch = libsForQt5.callPackage ../applications/misc/mediaelch { };
+  mediaelch = qt6Packages.callPackage ../applications/misc/mediaelch { };
 
   mediainfo = callPackage ../applications/misc/mediainfo { };
 
