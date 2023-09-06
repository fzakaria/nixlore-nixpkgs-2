From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cffsubr: fix darwin build
Date: Wed, 06 Sep 2023 15:45:08 +0000
Message-ID: <253648.patch.cc7d5c3562c9@nixpkgs.nixlore.dev>
In-Reply-To: <253648@nixpkgs.nixlore.dev>
References: <253648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253648/commits/cc7d5c3562c90151d0d6b0bb6abaf43c4cc2c5a5
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cffsubr/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cffsubr/default.nix b/pkgs/development/python-modules/cffsubr/default.nix
index e86277cf2782..ab20409ce8a3 100644
--- a/pkgs/development/python-modules/cffsubr/default.nix
+++ b/pkgs/development/python-modules/cffsubr/default.nix
@@ -7,6 +7,7 @@
 , pytestCheckHook
 , setuptools-scm
 , wheel
+, xcbuild
 }:
 
 buildPythonPackage rec {
@@ -31,6 +32,8 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     setuptools-scm
     wheel
+  ] ++ lib.optionals stdenv.isDarwin [
+    xcbuild
   ];
 
   propagatedBuildInputs = [
@@ -44,7 +47,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "cffsubr" ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Standalone CFF subroutinizer based on AFDKO tx";
     homepage = "https://github.com/adobe-type-tools/cffsubr";
     license = licenses.asl20;
