From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] freexl: 1.0.6 -> 2.0.0
Date: Sun, 06 Aug 2023 19:23:06 +0000
Message-ID: <247563.patch.04890bc14e9b@nixpkgs.nixlore.dev>
In-Reply-To: <247563@nixpkgs.nixlore.dev>
References: <247563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247563/commits/04890bc14e9b66cefbf43f7adedc818cced93468
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/freexl/default.nix | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/freexl/default.nix b/pkgs/development/libraries/freexl/default.nix
index 7bc1322ccc8c..ac5609425b56 100644
--- a/pkgs/development/libraries/freexl/default.nix
+++ b/pkgs/development/libraries/freexl/default.nix
@@ -1,17 +1,29 @@
-{ lib, stdenv, fetchurl, validatePkgConfig, libiconv }:
+{ lib
+, stdenv
+, fetchurl
+, validatePkgConfig
+, expat
+, minizip
+, zlib
+, libiconv
+}:
 
 stdenv.mkDerivation rec {
   pname = "freexl";
-  version = "1.0.6";
+  version = "2.0.0";
 
   src = fetchurl {
     url = "https://www.gaia-gis.it/gaia-sins/freexl-${version}.tar.gz";
-    hash = "sha256-Pei1ej0TDLKIHqUtOqnOH+7bG1e32qTrN/dRQE+Q/CI=";
+    hash = "sha256-F2cF8d5Yq3we679cbeRqt2/Ni4VlCNvSj1ZI98bhp/A=";
   };
 
   nativeBuildInputs = [ validatePkgConfig ];
 
-  buildInputs = lib.optional stdenv.isDarwin libiconv;
+  buildInputs = [
+    expat
+    minizip
+    zlib
+  ] ++ lib.optional stdenv.isDarwin libiconv;
 
   enableParallelBuilding = true;
 
