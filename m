From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] pdfhummus: 4.5.6 -> 4.5.8
Date: Sat, 15 Jul 2023 17:19:56 +0000
Message-ID: <243684.patch.3afd8e03e585@nixpkgs.nixlore.dev>
In-Reply-To: <243684@nixpkgs.nixlore.dev>
References: <243684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243684/commits/3afd8e03e5858ad60355174c1939dee1d6cee9db
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/pdfhummus/default.nix           | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pdfhummus/default.nix b/pkgs/development/libraries/pdfhummus/default.nix
index 9c19e544c919..61c4d7b134c2 100644
--- a/pkgs/development/libraries/pdfhummus/default.nix
+++ b/pkgs/development/libraries/pdfhummus/default.nix
@@ -3,17 +3,22 @@
 , fetchFromGitHub
 , cmake
 , qtbase
+, zlib
+, freetype
+, libjpeg
+, libtiff
+, libpng
 }:
 
 stdenv.mkDerivation rec {
   pname = "pdfhummus";
-  version = "4.5.6";
+  version = "4.5.8";
 
   src = fetchFromGitHub {
     owner = "galkahana";
     repo = "PDF-Writer";
     rev = "v${version}";
-    hash = "sha256-F195hyUia6o+7PKPqNANf/Ixr8OYpj1HMaB0dqxyMBI=";
+    hash = "sha256-aL/icjoP0SQIWXiR0pCrSevkQYDdzPfZGx4xjmPr0AU=";
   };
 
   nativeBuildInputs = [
@@ -24,8 +29,22 @@ stdenv.mkDerivation rec {
     qtbase
   ];
 
+  propagatedBuildInputs = [
+    zlib
+    freetype
+    libjpeg
+    libtiff
+    libpng
+  ];
+
   dontWrapQtApps = true;
 
+  cmakeFlags = [
+    "-DUSE_BUNDLED=OFF"
+    # Use bundled LibAesgm
+    "-DUSE_UNBUNDLED_FALLBACK_BUNDLED=ON"
+  ];
+
   meta = with lib; {
     description = "A Fast and Free C++ Library for Creating, Parsing an Manipulating PDF Files and Streams";
     homepage = "https://www.pdfhummus.com";
