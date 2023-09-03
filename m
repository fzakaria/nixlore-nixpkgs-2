From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elementary-cmake-modules: remove
Date: Sun, 03 Sep 2023 22:01:57 +0000
Message-ID: <253185.patch.c61d755317a3@nixpkgs.nixlore.dev>
In-Reply-To: <253185@nixpkgs.nixlore.dev>
References: <253185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253185/commits/c61d755317a380eb649019d2415a8c261a962444
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository redirects to https://github.com/elementary/junk, with a message
saying "Branches serve as archives for code that is either retired from use or
not yet ready." Also, no other file in Nixpkgs tree uses this.
---
 .../elementary-cmake-modules/default.nix      | 29 -------------------
 .../elementary-cmake-modules/setup-hook.sh    |  4 ---
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 35 deletions(-)
 delete mode 100644 pkgs/development/libraries/elementary-cmake-modules/default.nix
 delete mode 100644 pkgs/development/libraries/elementary-cmake-modules/setup-hook.sh

diff --git a/pkgs/development/libraries/elementary-cmake-modules/default.nix b/pkgs/development/libraries/elementary-cmake-modules/default.nix
deleted file mode 100644
index 9f340545584ff..0000000000000
--- a/pkgs/development/libraries/elementary-cmake-modules/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, cmake, pkg-config }:
-
-stdenv.mkDerivation {
-  pname = "elementary-cmake-modules";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "elementary";
-    repo = "cmake-modules";
-    rev = "319ec5336e9f05f3f22b886cc2053ef3d4b6599e";
-    sha256 = "191hhvdxyqvh9axzndaqld7vrmv7xkn0czks908zhb2zpjhv9rby";
-  };
-
-  prePatch = ''
-    substituteInPlace CMakeLists.txt  \
-      --replace ' ''${CMAKE_ROOT}/Modules' " $out/lib/cmake"
-  '';
-
-  propagatedBuildInputs = [ cmake pkg-config ];
-
-  setupHook = ./setup-hook.sh;
-
-  meta = with lib; {
-    platforms = platforms.linux ++ platforms.darwin;
-    homepage = "https://github.com/elementary/cmake-modules";
-    license = licenses.gpl3Plus;
-    maintainers = [ maintainers.samdroid-apps ];
-  };
-}
diff --git a/pkgs/development/libraries/elementary-cmake-modules/setup-hook.sh b/pkgs/development/libraries/elementary-cmake-modules/setup-hook.sh
deleted file mode 100644
index 6408ac471577a..0000000000000
--- a/pkgs/development/libraries/elementary-cmake-modules/setup-hook.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-_elementaryCMakeEnvHook() {
-  cmakeFlagsArray+=(-DCMAKE_MODULE_PATH=@out@/lib/cmake)
-}
-addEnvHooks "$targetOffset" _elementaryCMakeEnvHook
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44986968eea25..5f7878ddb0dc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22032,8 +22032,6 @@ with pkgs;
 
   gnote = callPackage ../applications/office/gnote { };
 
-  elementary-cmake-modules = callPackage ../development/libraries/elementary-cmake-modules { };
-
   gtk2 = callPackage ../development/libraries/gtk/2.x.nix {
     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
   };
