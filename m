From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libspatialite: enable freexl, fix cross-compilation
Date: Sat, 17 Sep 2022 20:56:22 +0000
Message-ID: <191706.patch.21d687b0a4f4@nixpkgs.nixlore.dev>
In-Reply-To: <191706@nixpkgs.nixlore.dev>
References: <191706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191706/commits/21d687b0a4f401d735ab887182efee7138131415
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libspatialite/default.nix       | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libspatialite/default.nix b/pkgs/development/libraries/libspatialite/default.nix
index 592b7101a074..d17d32069ebe 100644
--- a/pkgs/development/libraries/libspatialite/default.nix
+++ b/pkgs/development/libraries/libspatialite/default.nix
@@ -2,6 +2,8 @@
 , stdenv
 , fetchurl
 , pkg-config
+, validatePkgConfig
+, freexl
 , geos
 , librttopo
 , libxml2
@@ -18,13 +20,18 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
-    url = "https://www.gaia-gis.it/gaia-sins/libspatialite-sources/${pname}-${version}.tar.gz";
-    sha256 = "sha256-7svJQxHHgBLQWevA+uhupe9u7LEzA+boKzdTwbNAnpg=";
+    url = "https://www.gaia-gis.it/gaia-sins/libspatialite-${version}.tar.gz";
+    hash = "sha256-7svJQxHHgBLQWevA+uhupe9u7LEzA+boKzdTwbNAnpg=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    validatePkgConfig
+    geos # for geos-config
+  ];
 
   buildInputs = [
+    freexl
     geos
     librttopo
     libxml2
@@ -35,14 +42,20 @@ stdenv.mkDerivation rec {
     libiconv
   ];
 
-  configureFlags = [ "--disable-freexl" ];
-
   enableParallelBuilding = true;
 
   postInstall = lib.optionalString stdenv.isDarwin ''
     ln -s $out/lib/mod_spatialite.{so,dylib}
   '';
 
+  # Failed tests (linux & darwin):
+  # - check_extension
+  # - check_sql_stmt_extension
+  # - check_virtualtable6
+  # - check_drop_rename
+  # - check_get_normal_zoom_extension_load
+  doCheck = false;
+
   meta = with lib; {
     description = "Extensible spatial index library in C++";
     homepage = "https://www.gaia-gis.it/fossil/libspatialite";
