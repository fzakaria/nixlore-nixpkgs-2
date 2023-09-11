From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] the-legend-of-edgar: migrate to by-name
Date: Mon, 11 Sep 2023 16:59:53 +0000
Message-ID: <254584.patch.d8ad05edf8dd@nixpkgs.nixlore.dev>
In-Reply-To: <254584@nixpkgs.nixlore.dev>
References: <254584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254584/commits/d8ad05edf8dd32614280fcd48fc56ba08462719c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../th/the-legend-of-edgar/package.nix        | 73 +++++++++++++++++++
 pkgs/games/the-legend-of-edgar/default.nix    | 73 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 73 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/th/the-legend-of-edgar/package.nix
 delete mode 100644 pkgs/games/the-legend-of-edgar/default.nix

diff --git a/pkgs/by-name/th/the-legend-of-edgar/package.nix b/pkgs/by-name/th/the-legend-of-edgar/package.nix
new file mode 100644
index 000000000000..eab0b772336b
--- /dev/null
+++ b/pkgs/by-name/th/the-legend-of-edgar/package.nix
@@ -0,0 +1,73 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, SDL2
+, SDL2_image
+, SDL2_mixer
+, SDL2_ttf
+, gettext
+, libpng
+, pkg-config
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "the-legend-of-edgar";
+  version = "1.36-unstable-2023-07-11";
+
+  src = fetchFromGitHub {
+    owner = "riksweeney";
+    repo = "edgar";
+    rev = "8344b385b65e8226455c7e88bd5aca57caa3c520";
+    hash = "sha256-dOLKMsyQkVZ7gBiURfr/tFbu3xSqei8A/M2HSZgAFnI=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    SDL2_ttf
+    libpng
+    zlib
+  ];
+
+  dontConfigure = true;
+
+  makefile = "makefile";
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "BIN_DIR=${placeholder "out"}/bin/"
+  ];
+
+  hardeningDisable = [
+    "fortify"
+  ];
+
+  meta = {
+    homepage = "https://www.parallelrealities.co.uk/games/edgar";
+    description = "A 2D platform game with a persistent world";
+    longDescription = ''
+      When Edgar's father fails to return home after venturing out one dark and
+      stormy night, Edgar fears the worst: he has been captured by the evil
+      sorcerer who lives in a fortress beyond the forbidden swamp.
+
+      Donning his armour, Edgar sets off to rescue him, but his quest will not
+      be easy...
+
+      The Legend of Edgar is a platform game, not unlike those found on the
+      Amiga and SNES. Edgar must battle his way across the world, solving
+      puzzles and defeating powerful enemies to achieve his quest.
+    '';
+    license = lib.licenses.gpl1Plus;
+    mainProgram = "edgar";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.isDarwin;
+  };
+})
diff --git a/pkgs/games/the-legend-of-edgar/default.nix b/pkgs/games/the-legend-of-edgar/default.nix
deleted file mode 100644
index eab0b772336b..000000000000
--- a/pkgs/games/the-legend-of-edgar/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, SDL2
-, SDL2_image
-, SDL2_mixer
-, SDL2_ttf
-, gettext
-, libpng
-, pkg-config
-, zlib
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "the-legend-of-edgar";
-  version = "1.36-unstable-2023-07-11";
-
-  src = fetchFromGitHub {
-    owner = "riksweeney";
-    repo = "edgar";
-    rev = "8344b385b65e8226455c7e88bd5aca57caa3c520";
-    hash = "sha256-dOLKMsyQkVZ7gBiURfr/tFbu3xSqei8A/M2HSZgAFnI=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_image
-    SDL2_mixer
-    SDL2_ttf
-    libpng
-    zlib
-  ];
-
-  dontConfigure = true;
-
-  makefile = "makefile";
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "BIN_DIR=${placeholder "out"}/bin/"
-  ];
-
-  hardeningDisable = [
-    "fortify"
-  ];
-
-  meta = {
-    homepage = "https://www.parallelrealities.co.uk/games/edgar";
-    description = "A 2D platform game with a persistent world";
-    longDescription = ''
-      When Edgar's father fails to return home after venturing out one dark and
-      stormy night, Edgar fears the worst: he has been captured by the evil
-      sorcerer who lives in a fortress beyond the forbidden swamp.
-
-      Donning his armour, Edgar sets off to rescue him, but his quest will not
-      be easy...
-
-      The Legend of Edgar is a platform game, not unlike those found on the
-      Amiga and SNES. Edgar must battle his way across the world, solving
-      puzzles and defeating powerful enemies to achieve his quest.
-    '';
-    license = lib.licenses.gpl1Plus;
-    mainProgram = "edgar";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.isDarwin;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7450ba835732..1fe4b3b38f79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38620,8 +38620,6 @@ with pkgs;
 
   tcl2048 = callPackage ../games/tcl2048 { };
 
-  the-legend-of-edgar = callPackage ../games/the-legend-of-edgar { };
-
   the-powder-toy = callPackage ../games/the-powder-toy {
     lua = lua5_1;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
