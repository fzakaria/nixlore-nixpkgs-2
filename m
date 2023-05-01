From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] dhewm3: move to games/doom-ports
Date: Mon, 01 May 2023 19:29:01 +0000
Message-ID: <229348.patch.6f381764781f@nixpkgs.nixlore.dev>
In-Reply-To: <229348@nixpkgs.nixlore.dev>
References: <229348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229348/commits/6f381764781f6cb41576f02857826e5bafcf8be6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dhewm3/default.nix            | 45 ------------------------
 pkgs/games/doom-ports/dhewm3/default.nix | 45 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 +--
 3 files changed, 47 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/games/dhewm3/default.nix
 create mode 100644 pkgs/games/doom-ports/dhewm3/default.nix

diff --git a/pkgs/games/dhewm3/default.nix b/pkgs/games/dhewm3/default.nix
deleted file mode 100644
index 20e9f986f0c9..000000000000
--- a/pkgs/games/dhewm3/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, SDL2, libGLU, libGL, zlib, libjpeg, libogg, libvorbis
-, openal, curl, copyDesktopItems, makeDesktopItem }:
-
-stdenv.mkDerivation rec {
-  pname = "dhewm3";
-  version = "1.5.2";
-
-  src = fetchFromGitHub {
-    owner = "dhewm";
-    repo = "dhewm3";
-    rev = version;
-    sha256 = "sha256-3ONOP/pRp04rxehXxgCCan1fPCqAs2bVDU/R4HPN1xQ=";
-  };
-
-  # Add libGLU libGL linking
-  patchPhase = ''
-    sed -i 's/\<idlib\()\?\)$/idlib GL\1/' neo/CMakeLists.txt
-  '';
-
-  preConfigure = ''
-    cd "$(ls -d dhewm3-*.src)"/neo
-  '';
-
-  nativeBuildInputs = [ cmake copyDesktopItems ];
-  buildInputs = [ SDL2 libGLU libGL zlib libjpeg libogg libvorbis openal curl ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "dhewm3";
-      exec = "dhewm3";
-      desktopName = "Doom 3";
-      categories = [ "Game" ];
-    })
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/dhewm/dhewm3";
-    description = "Doom 3 port to SDL";
-    license = lib.licenses.gpl3;
-    maintainers = with maintainers; [ MP2E ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/games/doom-ports/dhewm3/default.nix b/pkgs/games/doom-ports/dhewm3/default.nix
new file mode 100644
index 000000000000..20e9f986f0c9
--- /dev/null
+++ b/pkgs/games/doom-ports/dhewm3/default.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, fetchFromGitHub, cmake, SDL2, libGLU, libGL, zlib, libjpeg, libogg, libvorbis
+, openal, curl, copyDesktopItems, makeDesktopItem }:
+
+stdenv.mkDerivation rec {
+  pname = "dhewm3";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "dhewm";
+    repo = "dhewm3";
+    rev = version;
+    sha256 = "sha256-3ONOP/pRp04rxehXxgCCan1fPCqAs2bVDU/R4HPN1xQ=";
+  };
+
+  # Add libGLU libGL linking
+  patchPhase = ''
+    sed -i 's/\<idlib\()\?\)$/idlib GL\1/' neo/CMakeLists.txt
+  '';
+
+  preConfigure = ''
+    cd "$(ls -d dhewm3-*.src)"/neo
+  '';
+
+  nativeBuildInputs = [ cmake copyDesktopItems ];
+  buildInputs = [ SDL2 libGLU libGL zlib libjpeg libogg libvorbis openal curl ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "dhewm3";
+      exec = "dhewm3";
+      desktopName = "Doom 3";
+      categories = [ "Game" ];
+    })
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/dhewm/dhewm3";
+    description = "Doom 3 port to SDL";
+    license = lib.licenses.gpl3;
+    maintainers = with maintainers; [ MP2E ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2f7dc10b3b0..26eda3fd3b0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35739,6 +35739,8 @@ with pkgs;
 
   ### GAMES/DOOM-PORTS
 
+  dhewm3 = callPackage ../games/doom-ports/dhewm3 { };
+
   doomseeker = qt5.callPackage ../games/doom-ports/doomseeker { };
 
   chocolateDoom = callPackage ../games/doom-ports/chocolate-doom { };
@@ -36015,8 +36017,6 @@ with pkgs;
     };
   };
 
-  dhewm3 = callPackage ../games/dhewm3 { };
-
   domination = callPackage ../games/domination { };
 
   duckmarines = callPackage ../games/duckmarines { love = love_0_10; };
