From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudcompare: Improve Qt wrapping.
Date: Sat, 27 Jun 2020 21:53:28 +0000
Message-ID: <91692.patch.96776d5a2fbd@nixpkgs.nixlore.dev>
In-Reply-To: <91692@nixpkgs.nixlore.dev>
References: <91692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91692/commits/96776d5a2fbda19d00777d7791d69340ef0a69c2
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I learned in the review of #91627.
---
 pkgs/applications/graphics/cloudcompare/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/graphics/cloudcompare/default.nix b/pkgs/applications/graphics/cloudcompare/default.nix
index 848441912350..209a6a4753b1 100644
--- a/pkgs/applications/graphics/cloudcompare/default.nix
+++ b/pkgs/applications/graphics/cloudcompare/default.nix
@@ -1,7 +1,7 @@
-{ stdenv
+{ lib
+, mkDerivation
 , fetchFromGitHub
 , cmake
-, wrapQtAppsHook
 , dxflib
 , eigen
 , flann
@@ -16,7 +16,7 @@
 , xercesc
 }:
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "cloudcompare";
   version = "2.11.0";
 
@@ -36,7 +36,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     eigen # header-only
-    wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -73,7 +72,7 @@ stdenv.mkDerivation rec {
     "-DPLUGIN_IO_QRDB=OFF" # Riegl rdblib is proprietary; not packaged in nixpkgs
   ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "3D point cloud and mesh processing software";
     homepage = "https://cloudcompare.org";
     license = licenses.gpl2Plus;
