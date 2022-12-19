From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyparsing: refactor
Date: Mon, 19 Dec 2022 14:50:26 +0000
Message-ID: <206865.patch.16e4fc2b25cf@nixpkgs.nixlore.dev>
In-Reply-To: <206865@nixpkgs.nixlore.dev>
References: <206865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206865/commits/16e4fc2b25cf9df1fe009d7c3547e6a9a9a9ecf0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is ugly and confusing to use `let myself = ... in myself`.
---
 .../python-modules/pyparsing/default.nix      | 70 ++++++++++---------
 1 file changed, 37 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/pyparsing/default.nix b/pkgs/development/python-modules/pyparsing/default.nix
index 3d10fca06c05..95b1b5600959 100644
--- a/pkgs/development/python-modules/pyparsing/default.nix
+++ b/pkgs/development/python-modules/pyparsing/default.nix
@@ -5,45 +5,49 @@
 , jinja2
 , pytestCheckHook
 , railroad-diagrams
+, pyparsing
 }:
 
-let
-  pyparsing = buildPythonPackage rec {
-    pname = "pyparsing";
-    version = "3.0.9";
-    format = "pyproject";
+buildPythonPackage rec {
+  pname = "pyparsing";
+  version = "3.0.9";
+  format = "pyproject";
 
-    src = fetchFromGitHub {
-      owner = "pyparsing";
-      repo = pname;
-      rev = "pyparsing_${version}";
-      sha256 = "sha256-aCRyJQyLf8qQ6NO41q+HC856TjIHzIt0vyVBLV+3teE=";
-    };
+  src = fetchFromGitHub {
+    owner = "pyparsing";
+    repo = pname;
+    rev = "pyparsing_${version}";
+    sha256 = "sha256-aCRyJQyLf8qQ6NO41q+HC856TjIHzIt0vyVBLV+3teE=";
+  };
 
-    nativeBuildInputs = [
-      flit-core
-    ];
+  nativeBuildInputs = [
+    flit-core
+  ];
 
-    # circular dependencies with pytest if enabled by default
-    doCheck = false;
-    checkInputs = [
-      jinja2
-      pytestCheckHook
-      railroad-diagrams
-    ];
+  # circular dependencies with pytest if enabled by default
+  doCheck = false;
+  checkInputs = [
+    jinja2
+    pytestCheckHook
+    railroad-diagrams
+  ];
 
-    pythonImportsCheck = [ "pyparsing" ];
+  pythonImportsCheck = [ "pyparsing" ];
 
-    passthru.tests = {
-      check = pyparsing.overridePythonAttrs (_: { doCheck = true; });
-    };
+  passthru.tests = {
+    check = pyparsing.overridePythonAttrs (_: { doCheck = true; });
+  };
 
-    meta = with lib; {
-      homepage = "https://github.com/pyparsing/pyparsing";
-      description = "An alternative approach to creating and executing simple grammars, vs. the traditional lex/yacc approach, or the use of regular expressions";
-      license = licenses.mit;
-      maintainers = with maintainers; [ kamadorueda ];
-    };
+  meta = with lib; {
+    homepage = "https://github.com/pyparsing/pyparsing";
+    description = "Python library for creating PEG parsers";
+    longDescription = ''
+      The pyparsing module is an alternative approach to creating and executing
+      simple grammars, vs. the traditional lex/yacc approach, or the use of
+      regular expressions. The pyparsing module provides a library of classes
+      that client code uses to construct the grammar directly in Python code.
+   '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ kamadorueda ];
   };
-in
-pyparsing
+}
