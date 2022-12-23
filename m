From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] octavePackages.mapping: add gdal library for reading raster files
Date: Fri, 23 Dec 2022 02:00:09 +0000
Message-ID: <207359.patch.3d87986dd0ee@nixpkgs.nixlore.dev>
In-Reply-To: <207359@nixpkgs.nixlore.dev>
References: <207359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207359/commits/3d87986dd0ee8ff63769512f4edebce105fae209
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/mapping/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/octave-modules/mapping/default.nix b/pkgs/development/octave-modules/mapping/default.nix
index 2c91fad72264..13d7fd5dd526 100644
--- a/pkgs/development/octave-modules/mapping/default.nix
+++ b/pkgs/development/octave-modules/mapping/default.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , io # >= 2.2.7
 , geometry # >= 4.0.0
+, gdal
 }:
 
 buildOctavePackage rec {
@@ -14,6 +15,10 @@ buildOctavePackage rec {
     sha256 = "sha256-mrUQWqC15Ul5AHDvhMlNStqIMG2Zxa+hB2vDyeizLaI=";
   };
 
+  buildInputs = [
+    gdal
+  ];
+
   requiredOctavePackages = [
     io
     geometry
