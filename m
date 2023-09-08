From: "koalp" <koalp@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudcompare: add draco io plugin
Date: Fri, 08 Sep 2023 21:15:25 +0000
Message-ID: <254102.patch.cefe4652d44d@nixpkgs.nixlore.dev>
In-Reply-To: <254102@nixpkgs.nixlore.dev>
References: <254102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254102/commits/cefe4652d44dd72cb40da77cfd31d0939e9084ab
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for draco point cloud format was missing.

The IO plugin to support draco format has been added.
---
 pkgs/applications/graphics/cloudcompare/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/graphics/cloudcompare/default.nix b/pkgs/applications/graphics/cloudcompare/default.nix
index 6a8e973c1beb..224d75a17d28 100644
--- a/pkgs/applications/graphics/cloudcompare/default.nix
+++ b/pkgs/applications/graphics/cloudcompare/default.nix
@@ -5,6 +5,7 @@
 , cmake
 , boost
 , cgal_5
+, draco
 , eigen
 , flann
 , gdal
@@ -42,6 +43,7 @@ mkDerivation rec {
   buildInputs = [
     boost
     cgal_5
+    draco
     flann
     gdal
     gmp
@@ -68,6 +70,8 @@ mkDerivation rec {
     "-DPLUGIN_IO_QADDITIONAL=ON"
     "-DPLUGIN_IO_QCORE=ON"
     "-DPLUGIN_IO_QCSV_MATRIX=ON"
+    "-DPLUGIN_IO_QCSV_MATRIX=ON"
+    "-DPLUGIN_IO_QDRACO=ON"
     "-DPLUGIN_IO_QE57=ON"
     "-DPLUGIN_IO_QFBX=OFF" # Autodesk FBX SDK is gratis+proprietary; not packaged in nixpkgs
     "-DPLUGIN_IO_QPDAL=ON" # required for .las/.laz support
