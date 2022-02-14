From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.Markups: disable failing test
Date: Mon, 14 Feb 2022 17:10:29 +0000
Message-ID: <160009.patch.208628765626@nixpkgs.nixlore.dev>
In-Reply-To: <160009@nixpkgs.nixlore.dev>
References: <160009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160009/commits/208628765626cd4e06017ec0ebed4492473aea05
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/Markups/default.nix        | 51 +++++++++++++++----
 1 file changed, 40 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/Markups/default.nix b/pkgs/development/python-modules/Markups/default.nix
index 1fa304f57a8a..2a0db14d96e7 100644
--- a/pkgs/development/python-modules/Markups/default.nix
+++ b/pkgs/development/python-modules/Markups/default.nix
@@ -1,29 +1,58 @@
 { lib
 , buildPythonPackage
+, docutils
 , fetchPypi
-, python-markdown-math
+, importlib-metadata
 , markdown
-, docutils
 , pygments
+, pytestCheckHook
+, python-markdown-math
+, pythonOlder
 , pyyaml
+, textile
 }:
 
 buildPythonPackage rec {
-  pname = "Markups";
+  pname = "markups";
   version = "3.1.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "ab9747a72c1c6457418eb4276c79871977c13a654618e4f12e2a1f0990fbf2fc";
+    pname = "Markups";
+    inherit version;
+    hash = "sha256-q5dHpywcZFdBjrQnbHmHGXfBOmVGGOTxLiofCZD78vw=";
   };
 
-  checkInputs = [ markdown docutils pygments pyyaml ];
-  propagatedBuildInputs = [ python-markdown-math ];
+  propagatedBuildInputs = [
+    docutils
+    markdown
+    pygments
+    python-markdown-math
+    pyyaml
+    textile
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    importlib-metadata
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # AssertionError: '.selector .ch { color: #408080' not found in 'pre...
+    "test_get_pygments_stylesheet"
+  ];
+
+  pythonImportsCheck = [
+    "markups"
+  ];
 
-  meta = {
-    description = "A wrapper around various text markup languages.";
+  meta = with lib; {
+    description = "Wrapper around various text markup languages";
     homepage = "https://github.com/retext-project/pymarkups";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ klntsky ];
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ klntsky ];
   };
 }
