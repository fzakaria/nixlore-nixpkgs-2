From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.skia-pathops: 0.7.4 -> 0.8.0, mark broken for PyPy
Date: Sun, 02 Jul 2023 02:46:46 +0000
Message-ID: <241016.patch.16038365b865@nixpkgs.nixlore.dev>
In-Reply-To: <241016@nixpkgs.nixlore.dev>
References: <241016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241016/commits/16038365b865102116048031986be568631b121d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skia-pathops/default.nix   | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/skia-pathops/default.nix b/pkgs/development/python-modules/skia-pathops/default.nix
index 9cb4775fa13c..fe1620442dd9 100644
--- a/pkgs/development/python-modules/skia-pathops/default.nix
+++ b/pkgs/development/python-modules/skia-pathops/default.nix
@@ -1,27 +1,30 @@
 { lib
-, stdenv
+, ApplicationServices
+, OpenGL
 , buildPythonPackage
 , cython
-, ninja
-, setuptools-scm
-, setuptools
 , fetchPypi
 , gn
+, isPyPy
+, ninja
 , pytestCheckHook
+, pythonOlder
+, setuptools
+, setuptools-scm
+, stdenv
 , xcodebuild
-, ApplicationServices
-, OpenGL
 }:
 
 buildPythonPackage rec {
   pname = "skia-pathops";
-  version = "0.7.4";
+  version = "0.8.0";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     pname = "skia-pathops";
     inherit version;
     extension = "zip";
-    hash = "sha256-Ci/e6Ht62wGMv6bpXvnkKZ7WOwCAvidnejD/77ypE1A=";
+    hash = "sha256-0SrxzvKL5KbzNgZdBtMeO006bCKFB6gdOgxZbXignO4=";
   };
 
   postPatch = ''
@@ -50,8 +53,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python access to operations on paths using the Skia library";
-    homepage = "https://skia.org/dev/present/pathops";
+    homepage = "https://github.com/fonttools/skia-pathops";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.BarinovMaxim ];
+    # ERROR at //gn/BUILDCONFIG.gn:87:14: Script returned non-zero exit code.
+    broken = isPyPy;
   };
 }
