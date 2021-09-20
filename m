From: =?utf-8?q?Matthias_Ri=C3=9Fe?= <matthias.risze@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eccodes: 2.12.5 -> 2.23.0
Date: Mon, 20 Sep 2021 13:29:33 +0000
Message-ID: <138706.patch.2fa0810d1124@nixpkgs.nixlore.dev>
In-Reply-To: <138706@nixpkgs.nixlore.dev>
References: <138706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138706/commits/2fa0810d11248a2767c9dae9a9c6dfea59252547
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/eccodes/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/eccodes/default.nix b/pkgs/development/libraries/eccodes/default.nix
index 1050490a220b..76907e9dc87a 100644
--- a/pkgs/development/libraries/eccodes/default.nix
+++ b/pkgs/development/libraries/eccodes/default.nix
@@ -1,23 +1,23 @@
 { fetchurl, lib, stdenv
-, cmake, netcdf, openjpeg, libpng, gfortran
+, cmake, netcdf, openjpeg, libpng, gfortran, perl
 , enablePython ? false, pythonPackages
 , enablePosixThreads ? false
 , enableOpenMPThreads ? false}:
 with lib;
 stdenv.mkDerivation rec {
   pname = "eccodes";
-  version = "2.12.5";
+  version = "2.23.0";
 
   src = fetchurl {
     url = "https://confluence.ecmwf.int/download/attachments/45757960/eccodes-${version}-Source.tar.gz";
-    sha256 = "0576fccng4nvmq5gma1nb1v00if5cwl81w4nv5zkb80q5wicn50c";
+    sha256 = "sha256-y9yFMlN+loLxqT3bA0QEFrZpBqTMJd7Dy9c5QNGUvww=";
   };
 
   postPatch = ''
     substituteInPlace cmake/FindOpenJPEG.cmake --replace openjpeg-2.1 ${openjpeg.incDir}
   '';
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake perl ];
 
   buildInputs = [ netcdf
                   openjpeg
