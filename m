From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fonttools: fix for aarch64-darwin
Date: Thu, 30 Jun 2022 22:56:43 +0000
Message-ID: <179760.patch.8e7f3ac8f6f1@nixpkgs.nixlore.dev>
In-Reply-To: <179760@nixpkgs.nixlore.dev>
References: <179760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179760/commits/8e7f3ac8f6f1032f38b53ec7730eea13c919efec
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skia-pathops is broken on aarch64-darwin
---
 pkgs/development/python-modules/fonttools/default.nix    | 8 +++++---
 pkgs/development/python-modules/skia-pathops/default.nix | 2 ++
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
index ba9929caacce..88789f6b57f3 100644
--- a/pkgs/development/python-modules/fonttools/default.nix
+++ b/pkgs/development/python-modules/fonttools/default.nix
@@ -57,12 +57,14 @@ buildPythonPackage rec {
 
   checkInputs = [
     pytestCheckHook
-  ] ++ lib.concatLists (lib.attrVals [
+  ] ++ lib.concatLists (lib.attrVals ([
     "woff"
     "interpolatable"
-    "pathops"
+  ] ++ lib.optionals (!skia-pathops.meta.broken) [
+    "pathops" # broken
+  ] ++ [
     "repacker"
-  ] passthru.optional-dependencies);
+  ]) passthru.optional-dependencies);
 
   pythonImportsCheck = [ "fontTools" ];
 
diff --git a/pkgs/development/python-modules/skia-pathops/default.nix b/pkgs/development/python-modules/skia-pathops/default.nix
index 53d1fb1227d7..28a67e67d91a 100644
--- a/pkgs/development/python-modules/skia-pathops/default.nix
+++ b/pkgs/development/python-modules/skia-pathops/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , cython
 , ninja
@@ -39,5 +40,6 @@ buildPythonPackage rec {
     homepage = "https://skia.org/dev/present/pathops";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.BarinovMaxim ];
+    broken = stdenv.isDarwin && stdenv.isAarch64; # clang-11: error: the clang compiler does not support '-march=armv7-a'
   };
 }
