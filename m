From: "Elliot Cameron" <elliot@unit410.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocl-icd: update platforms; remove recursive record
Date: Sat, 11 Sep 2021 03:01:06 +0000
Message-ID: <137342.patch.8dd5cab2c9f7@nixpkgs.nixlore.dev>
In-Reply-To: <137342@nixpkgs.nixlore.dev>
References: <137342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137342/commits/8dd5cab2c9f7f18860b1cc233f0471a9aca44edc
X-GitHub-Login: elliot-u410
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ocl-icd/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
index 75dd5ecd541f..7542596c9391 100644
--- a/pkgs/development/libraries/ocl-icd/default.nix
+++ b/pkgs/development/libraries/ocl-icd/default.nix
@@ -6,10 +6,11 @@
 , addOpenGLRunpath
 , autoreconfHook
 }:
-
-stdenv.mkDerivation rec {
-  pname = "ocl-icd";
+let
   version = "2.3.1";
+in stdenv.mkDerivation {
+  pname = "ocl-icd";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "OCL-dev";
@@ -25,14 +26,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ opencl-headers ];
 
-  postPatch = ''
-    sed -i 's,"/etc/OpenCL/vendors","${addOpenGLRunpath.driverLink}/etc/OpenCL/vendors",g' ocl_icd_loader.c
-  '';
-
   meta = with lib; {
     description = "OpenCL ICD Loader for ${opencl-headers.name}";
     homepage    = "https://github.com/OCL-dev/ocl-icd";
     license     = licenses.bsd2;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
