From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netcdf: 4.8.1 -> 4.9.0
Date: Fri, 01 Jul 2022 03:10:37 +0000
Message-ID: <179765.patch.22f96886cfb3@nixpkgs.nixlore.dev>
In-Reply-To: <179765@nixpkgs.nixlore.dev>
References: <179765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179765/commits/22f96886cfb31111f35f91761eadf60c22df0460
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Unidata/netcdf-c/releases/tag/v4.9.0
---
 pkgs/development/libraries/netcdf/default.nix | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/netcdf/default.nix b/pkgs/development/libraries/netcdf/default.nix
index da2ad9c3f9ba..76478bc80c65 100644
--- a/pkgs/development/libraries/netcdf/default.nix
+++ b/pkgs/development/libraries/netcdf/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv
 , fetchurl, unzip
 , hdf5
+, libxml2
 , m4
 , curl # for DAP
 , removeReferencesTo
@@ -10,11 +11,11 @@ let
   inherit (hdf5) mpiSupport mpi;
 in stdenv.mkDerivation rec {
   pname = "netcdf" + lib.optionalString mpiSupport "-mpi";
-  version = "4.8.1";
+  version = "4.9.0";
 
   src = fetchurl {
     url = "https://downloads.unidata.ucar.edu/netcdf-c/${version}/netcdf-c-${version}.tar.gz";
-    sha256 = "1cbjwjmp9691clacw5v88hmpz46ngxs3bfpkf2xy1j7cvlkc72l0";
+    hash = "sha256-TJVgIrecCOXhTu6N9RsTwo5hIcK35/qtwhs3WUlAC0k=";
   };
 
   postPatch = ''
@@ -27,7 +28,13 @@ in stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ m4 removeReferencesTo ];
-  buildInputs = [ hdf5 curl mpi ];
+
+  buildInputs = [
+    curl
+    hdf5
+    libxml2
+    mpi
+  ];
 
   passthru = {
     inherit mpiSupport mpi;
@@ -50,12 +57,15 @@ in stdenv.mkDerivation rec {
   doCheck = !(mpiSupport || (stdenv.isDarwin && stdenv.isAarch64));
   checkInputs = [ unzip ];
 
+  preCheck = ''
+    export HOME=$TEMP
+  '';
+
   meta = {
-      description = "Libraries for the Unidata network Common Data Format";
-      platforms = lib.platforms.unix;
-      homepage = "https://www.unidata.ucar.edu/software/netcdf/";
-      license = {
-        url = "https://www.unidata.ucar.edu/software/netcdf/docs/copyright.html";
-      };
+    description = "Libraries for the Unidata network Common Data Format";
+    platforms = lib.platforms.unix;
+    homepage = "https://www.unidata.ucar.edu/software/netcdf/";
+    changelog = "https://docs.unidata.ucar.edu/netcdf-c/${version}/RELEASE_NOTES.html";
+    license = lib.licenses.bsd3;
   };
 }
