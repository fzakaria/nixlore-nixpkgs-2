From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.rnginline: Enable more tests
Date: Sat, 13 Aug 2022 09:13:43 +0000
Message-ID: <186413.patch.5514fc99c3db@nixpkgs.nixlore.dev>
In-Reply-To: <186413@nixpkgs.nixlore.dev>
References: <186413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186413/commits/5514fc99c3db4f4fe153223cbb398151c42b27e8
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rnginline/default.nix      | 42 ++++++++++++++-----
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/rnginline/default.nix b/pkgs/development/python-modules/rnginline/default.nix
index 9c4b6ad358e8..a64c035dbc95 100644
--- a/pkgs/development/python-modules/rnginline/default.nix
+++ b/pkgs/development/python-modules/rnginline/default.nix
@@ -1,4 +1,13 @@
-{ lib, fetchPypi, buildPythonPackage, lxml, docopt, six, pytestCheckHook, mock }:
+{ lib
+, fetchPypi
+, buildPythonPackage
+, lxml
+, docopt
+, six
+, pytestCheckHook
+, mock
+, fetchpatch
+}:
 
 buildPythonPackage rec {
   pname = "rnginline";
@@ -9,20 +18,33 @@ buildPythonPackage rec {
     sha256 = "sha256-j4W4zwHA4yA6iAFVa/LDKp00eeCX3PbmWkjd2LSUGfk=";
   };
 
-  propagatedBuildInputs = [ lxml docopt six ];
+  patches = [
+    # Fix failing tests. Should be included in releases after 0.0.2
+    # https://github.com/h4l/rnginline/issues/3
+    (fetchpatch {
+      url = "https://github.com/h4l/rnginline/commit/b1d1c8cda2a17d46627309950f2442021749c07e.patch";
+      sha256 = "sha256-XbisEwun2wPOp7eqW2YDVdayJ4sjAMG/ezFwgoCKe9o=";
+      name = "fix_tests_failing_collect.patch";
+    })
+  ];
 
-  checkInputs = [ pytestCheckHook mock ];
+  propagatedBuildInputs = [
+    docopt
+    lxml
+    six
+  ];
 
-  # Those tests does not succeed, a test dependency is likely missing but nothing is specified upstream
-  disabledTestPaths = [
-    "rnginline/test/test_cmdline.py"
-    "rnginline/test/test_rnginline.py"
+  checkInputs = [
+    mock
+    pytestCheckHook
   ];
 
-  meta = {
+  pythonImportsCheck = [ "rnginline" ];
+
+  meta = with lib; {
     description = "A Python library and command-line tool for loading multi-file RELAX NG schemas from arbitary URLs, and flattening them into a single RELAX NG schema";
     homepage = "https://github.com/h4l/rnginline";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.lesuisse ];
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lesuisse ];
   };
 }
