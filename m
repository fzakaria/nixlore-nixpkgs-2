From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minizinc: 2.4.3 -> unstable-2020-09-22
Date: Wed, 23 Sep 2020 05:59:49 +0000
Message-ID: <98529.patch.d2f5234b48fd@nixpkgs.nixlore.dev>
In-Reply-To: <98529@nixpkgs.nixlore.dev>
References: <98529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98529/commits/d2f5234b48fd400ed53e90e9dc9bea6c0740a95b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/minizinc/default.nix | 23 ++++++---------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/minizinc/default.nix b/pkgs/development/tools/minizinc/default.nix
index 308343c1ec6f..4ccdfbb334fa 100644
--- a/pkgs/development/tools/minizinc/default.nix
+++ b/pkgs/development/tools/minizinc/default.nix
@@ -1,28 +1,17 @@
 { stdenv, fetchFromGitHub, fetchpatch, cmake, flex, bison }:
-let
-  version = "2.4.3";
-in
-stdenv.mkDerivation {
-  pname = "minizinc";
-  inherit version;
 
-  buildInputs = [ cmake flex bison ];
+stdenv.mkDerivation rec {
+  pname = "minizinc";
+  version = "unstable-2020-09-22";
 
   src = fetchFromGitHub {
     owner = "MiniZinc";
     repo = "libminizinc";
-    rev = version;
-    sha256 = "0mahf621zwwywimly5nd6j39j7qr48k5p7zwpfqnjq4wn010mbf8";
+    rev = "d4a286f8c8dae2d9d4c3a3cd43f9252f54c586d3";
+    sha256 = "0nni772hw2g6m33ff0j5b5c57gvm6vsibcdv52sndy10897nay86";
   };
 
-  patches = [
-    # Fix build with newer Bison versions:
-    # https://github.com/MiniZinc/libminizinc/issues/389
-    (fetchpatch {
-      url = "https://github.com/MiniZinc/libminizinc/commit/d3136f6f198d3081943c17ac6890dbe14a81d112.diff";
-      sha256 = "1f4wxn9422ndgq6dd0vqdxm2313srm7gn9nh82aas2xijdxlmz2c";
-    })
-  ];
+  nativeBuildInputs = [ cmake flex bison ];
 
   meta = with stdenv.lib; {
     homepage = "https://www.minizinc.org/";
