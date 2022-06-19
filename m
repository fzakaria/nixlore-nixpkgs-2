From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cmake: use a list of suitable uiToolkits instead of Boolean values
Date: Sun, 19 Jun 2022 05:12:37 +0000
Message-ID: <178206.patch.d6f12ab2f64a@nixpkgs.nixlore.dev>
In-Reply-To: <178206@nixpkgs.nixlore.dev>
References: <178206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178206/commits/d6f12ab2f64aa8b1523e9d02d4b1e92bfde8432f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, aborts when the list contains anything besides the acceptable options.
---
 .../tools/build-managers/cmake/default.nix    | 27 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  8 ++++--
 2 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index a63e79464752..4ed7006d77b8 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -20,18 +20,23 @@
 , SystemConfiguration
 , ps
 , isBootstrap ? false
-, useNcurses ? false
 , useOpenSSL ? !isBootstrap
 , useSharedLibraries ? (!isBootstrap && !stdenv.isCygwin)
-, withQt5 ? false
-, buildDocs ? (!isBootstrap && (useNcurses || withQt5))
+, uiToolkits ? [] # can contain "ncurses" and/or "qt5"
+, buildDocs ? !(isBootstrap || (uiToolkits == []))
 }:
 
+let
+  cursesUI = lib.elem "ncurses" uiToolkits;
+  qt5UI = lib.elem "qt5" uiToolkits;
+in
+# Accepts only "ncurses" and "qt5" as possible uiToolkits
+assert lib.subtractLists [ "ncurses" "qt5" ] uiToolkits == [];
 stdenv.mkDerivation rec {
   pname = "cmake"
     + lib.optionalString isBootstrap "-boot"
-    + lib.optionalString useNcurses "-cursesUI"
-    + lib.optionalString withQt5 "-qt5UI";
+    + lib.optionalString cursesUI "-cursesUI"
+    + lib.optionalString qt5UI "-qt5UI";
   version = "3.22.3";
 
   src = fetchurl {
@@ -67,7 +72,7 @@ stdenv.mkDerivation rec {
     setupHook
   ]
   ++ lib.optionals buildDocs [ texinfo ]
-  ++ lib.optionals withQt5 [ wrapQtAppsHook ];
+  ++ lib.optionals qt5UI [ wrapQtAppsHook ];
 
   buildInputs = lib.optionals useSharedLibraries [
     bzip2
@@ -80,8 +85,8 @@ stdenv.mkDerivation rec {
     rhash
   ]
   ++ lib.optional useOpenSSL openssl
-  ++ lib.optional useNcurses ncurses
-  ++ lib.optional withQt5 qtbase
+  ++ lib.optional cursesUI ncurses
+  ++ lib.optional qt5UI qtbase
   ++ lib.optional (stdenv.isDarwin && !isBootstrap) SystemConfiguration;
 
   propagatedBuildInputs = lib.optional stdenv.isDarwin ps;
@@ -102,7 +107,7 @@ stdenv.mkDerivation rec {
   ] ++ (if useSharedLibraries
         then [ "--no-system-jsoncpp" "--system-libs" ]
         else [ "--no-system-libs" ]) # FIXME: cleanup
-  ++ lib.optional withQt5 "--qt-gui"
+  ++ lib.optional qt5UI "--qt-gui"
   ++ lib.optionals buildDocs [
     "--sphinx-build=${sphinx}/bin/sphinx-build"
     "--sphinx-info"
@@ -129,7 +134,7 @@ stdenv.mkDerivation rec {
 
     "-DCMAKE_USE_OPENSSL=${if useOpenSSL then "ON" else "OFF"}"
     # Avoid depending on frameworks.
-    "-DBUILD_CursesDialog=${if useNcurses then "ON" else "OFF"}"
+    "-DBUILD_CursesDialog=${if cursesUI then "ON" else "OFF"}"
   ];
 
   # make install attempts to use the just-built cmake
@@ -160,6 +165,6 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ ttuegel lnl7 ];
     platforms = platforms.all;
-    broken = (withQt5 && stdenv.isDarwin);
+    broken = (qt5UI && stdenv.isDarwin);
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26a59d4cbdd6..2147f7c0a922 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15388,9 +15388,13 @@ with pkgs;
     SystemConfiguration = null;
   };
 
-  cmakeCurses = cmake.override { useNcurses = true; };
+  cmakeCurses = cmake.override {
+    uiToolkits = [ "ncurses" ];
+  };
 
-  cmakeWithGui = cmakeCurses.override { withQt5 = true; };
+  cmakeWithGui = cmake.override {
+    uiToolkits = [ "ncurses" "qt5" ];
+  };
 
   cmake-format = python3Packages.callPackage ../development/tools/cmake-format { };
 
