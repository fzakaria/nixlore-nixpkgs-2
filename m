From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyflakes: 3.0.1 -> 3.1.0
Date: Sat, 09 Sep 2023 08:08:17 +0000
Message-ID: <254194.patch.bdf58ac4721d@nixpkgs.nixlore.dev>
In-Reply-To: <254194@nixpkgs.nixlore.dev>
References: <254194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254194/commits/bdf58ac4721da727fdda35e83ff058c8527f5ade
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/PyCQA/pyflakes/blob/3.1.0/NEWS.rst
---
 .../python-modules/pyflakes/default.nix       | 24 +++++++------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pyflakes/default.nix b/pkgs/development/python-modules/pyflakes/default.nix
index d83c02783729..b08d24d32305 100644
--- a/pkgs/development/python-modules/pyflakes/default.nix
+++ b/pkgs/development/python-modules/pyflakes/default.nix
@@ -1,37 +1,29 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
-, fetchpatch, isPy311
 , pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pyflakes";
-  version = "3.0.1";
-
-  disabled = pythonOlder "3.6";
-
+  version = "3.1.0";
   format = "setuptools";
 
+  disabled = pythonOlder "3.8";
+
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7IsnamtgvYDe/tJa3X5DmIHBnmSFCv2bNGKD1BZf0P0=";
+    hash = "sha256-oKrgNMRE2wBxqgd5crpHaNQMgw2VOf1Fv0zT+PaZLvw=";
   };
 
-  patches = lib.optional isPy311 # could be made unconditional on rebuild
-    (fetchpatch {
-      name = "tests-py311.patch";
-      url = "https://github.com/PyCQA/pyflakes/commit/836631f2f73d45baa4021453d89fc9fd6f52be58.diff";
-      hash = "sha256-xlgql+bN0HsGnTMkwax3ZG/5wrbkUl/kQkjlr3lsgRw=";
-    })
-  ;
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "pyflakes" ];
+  pythonImportsCheck = [
+    "pyflakes"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/PyCQA/pyflakes";
