From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.reportlab: 3.6.9 -> 3.6.10
Date: Sun, 12 Jun 2022 17:23:17 +0000
Message-ID: <177425.patch.ed98d095a5e9@nixpkgs.nixlore.dev>
In-Reply-To: <177425@nixpkgs.nixlore.dev>
References: <177425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177425/commits/ed98d095a5e98da4fdafb404af0301da5356cb97
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reportlab/default.nix      | 29 ++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
index 35289d3b5d4b..a6c3c1495fa5 100644
--- a/pkgs/development/python-modules/reportlab/default.nix
+++ b/pkgs/development/python-modules/reportlab/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, pythonOlder
 , fetchPypi
 , freetype
 , pillow
@@ -12,17 +13,17 @@ let
   ft = freetype.overrideAttrs (oldArgs: { dontDisableStatic = true; });
 in buildPythonPackage rec {
   pname = "reportlab";
-  version = "3.6.9";
+  version = "3.6.10";
+
+  disabled = pythonOlder "3.7";
+
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-XQzDaCRWrSExUPbb/+fUfqtzfYCeUXwxYQM3a+VI+4Q=";
+    sha256 = "bf8cba95a2d5cf731e8b74c92b4f07d79ef286a2a78b617300e37e51cf955cb2";
   };
 
-  checkInputs = [ glibcLocales ];
-
-  buildInputs = [ ft pillow ];
-
   postPatch = ''
     substituteInPlace setup.py \
       --replace "mif = findFile(d,'ft2build.h')" "mif = findFile('${lib.getDev ft}','ft2build.h')"
@@ -37,16 +38,24 @@ in buildPythonPackage rec {
     rm tests/test_graphics_charts.py
   '';
 
+  buildInputs = [ ft ];
+
+  propagatedBuildInputs = [ pillow ];
+
   checkPhase = ''
+    runHook preCheck
+
     cd tests
-    LC_ALL="en_US.UTF-8" ${python.interpreter} runAll.py
-  '';
+    ${python.interpreter} runAll.py
 
-  # See https://bitbucket.org/pypy/compatibility/wiki/reportlab%20toolkit
-  disabled = isPyPy;
+    runHook postCheck
+  '';
 
   meta = {
     description = "An Open Source Python library for generating PDFs and graphics";
     homepage = "http://www.reportlab.com/";
+    changelog = "https://hg.reportlab.com/hg-public/reportlab/file/tip/CHANGES.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
