From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gama: refactor
Date: Tue, 10 Oct 2023 06:14:05 +0000
Message-ID: <260146.patch.7f796c3f7e25@nixpkgs.nixlore.dev>
In-Reply-To: <260146@nixpkgs.nixlore.dev>
References: <260146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260146/commits/7f796c3f7e2579272de54e0c8677a2b592706f54
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/by-name/ga/gama/package.nix | 43 +++++++++++++++++++++++++++-----
 1 file changed, 37 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ga/gama/package.nix b/pkgs/by-name/ga/gama/package.nix
index 790a9b2d216e..3dfc53389a71 100644
--- a/pkgs/by-name/ga/gama/package.nix
+++ b/pkgs/by-name/ga/gama/package.nix
@@ -1,24 +1,55 @@
-{ stdenv, fetchurl, lib, expat, octave, libxml2, texinfo, zip }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  expat,
+  texinfo,
+  zip,
+  octave,
+  libxml2,
+}:
 stdenv.mkDerivation rec {
   pname = "gama";
   version = "2.26";
 
   src = fetchurl {
     url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-8zKPPpbp66tD2zMmcv2H5xeCSdDhUk0uYPhqwpGqx9Y=";
+    hash = "sha256-8zKPPpbp66tD2zMmcv2H5xeCSdDhUk0uYPhqwpGqx9Y=";
   };
 
-  buildInputs = [ expat ];
+  buildInputs = [expat];
 
-  nativeBuildInputs = [ texinfo zip ];
+  nativeBuildInputs = [texinfo zip];
 
-  nativeCheckInputs = [ octave libxml2 ];
+  nativeCheckInputs = [octave libxml2];
   doCheck = true;
 
-  meta = with lib ; {
+  meta = with lib; {
     description = "Tools for adjustment of geodetic networks";
+    longDescription = ''
+      GNU Gama package is dedicated to the adjustment of surveying networks. It
+      is intended for use with traditional geodetic surveyings which are still
+      used and needed in special measurements, e.g. underground or high
+      precision engineering measurements (engineering geodesy), where the Global
+      Positioning System (GPS) cannot be used.
+
+      Adjustment in the local Cartesian coordinate systems is fully supported by
+      the command-line program `gama-local` that adjusts surveying (free)
+      networks of observed distances, directions, angles, height differences, 3D
+      vectors and observed coordinates (coordinates with given
+      variance-covariance matrix). You can use any orientation of XY axes and
+      observed directions.
+
+      Adjustment in global coordinate systems is supported by `gama-g3` program
+      for observed 3D vectors, distances and coordinates.
+    '';
     homepage = "https://www.gnu.org/software/gama/";
+    downloadPage = "https://mirrors.dotsrc.org/gnu/${pname}/${pname}-${version}.tar.gz";
+    changelog = "https://git.savannah.gnu.org/cgit/gama.git/tree/NEWS";
+    # See https://git.savannah.gnu.org/cgit/gama.git/tree/ChangeLog for code
+    # changes
     license = licenses.gpl3Plus;
+    mainProgram = "gama-local";
     platforms = platforms.all;
   };
 }
