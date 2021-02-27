From: "Lucas Ransan" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cemu: fix build
Date: Sat, 27 Feb 2021 17:44:27 +0000
Message-ID: <114577.patch.2e2b65525b6e@nixpkgs.nixlore.dev>
In-Reply-To: <114577@nixpkgs.nixlore.dev>
References: <114577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114577/commits/2e2b65525b6e77f2f7a2ac1e649ddd51d1335eb6
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/cemu/default.nix | 9 ++++++---
 pkgs/top-level/all-packages.nix                 | 4 +++-
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/math/cemu/default.nix b/pkgs/applications/science/math/cemu/default.nix
index 9d56ac70d921..8c5037c2cc5b 100644
--- a/pkgs/applications/science/math/cemu/default.nix
+++ b/pkgs/applications/science/math/cemu/default.nix
@@ -1,18 +1,19 @@
-{ fetchFromGitHub
+{ stdenv
+, fetchFromGitHub
 , lib
-, mkDerivation
 , SDL2
 , libGL
 , libarchive
 , libusb-compat-0_1
 , qtbase
 , qmake
+, wrapQtAppsHook
 , git
 , libpng_apng
 , pkg-config
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "CEmu";
   version = "1.3";
   src = fetchFromGitHub {
@@ -25,6 +26,7 @@ mkDerivation rec {
 
   nativeBuildInputs = [
     qmake
+    wrapQtAppsHook
     git
     pkg-config
   ];
@@ -40,6 +42,7 @@ mkDerivation rec {
 
   qmakeFlags = [
     "gui/qt"
+    "CONFIG+=ltcg" # https://github.com/CE-Programming/CEmu/issues/366
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 063205a3f173..458eb21957d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3124,7 +3124,9 @@ in
     inherit (darwin.apple_sdk.frameworks) Carbon IOKit;
   };
 
-  cemu = qt5.callPackage ../applications/science/math/cemu { };
+  cemu = qt5.callPackage ../applications/science/math/cemu {
+    stdenv = gcc9Stdenv;
+  };
 
   isolyzer = callPackage ../tools/cd-dvd/isolyzer { };
 
