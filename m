From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Packages.ruamel_yaml: remove python2 compatility from python3 file, add SuperSandro2000 as maintainer
Date: Fri, 29 Oct 2021 11:29:56 +0000
Message-ID: <143640.patch.418bbe4a6c12@nixpkgs.nixlore.dev>
In-Reply-To: <143640@nixpkgs.nixlore.dev>
References: <143640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143640/commits/418bbe4a6c127d7dd2a43e02d8b23ba4c80cb4dd
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ruamel_yaml/0.16.nix   | 10 +++++-----
 .../development/python-modules/ruamel_yaml/default.nix |  9 ++-------
 2 files changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/ruamel_yaml/0.16.nix b/pkgs/development/python-modules/ruamel_yaml/0.16.nix
index ed2ddf330659..b4734d0a53cc 100644
--- a/pkgs/development/python-modules/ruamel_yaml/0.16.nix
+++ b/pkgs/development/python-modules/ruamel_yaml/0.16.nix
@@ -2,9 +2,9 @@
 , buildPythonPackage
 , fetchPypi
 , ruamel_base
-, ruamel_ordereddict ? null
+, ruamel_ordereddict
 , ruamel_yaml_clib ? null
-, isPy3k
+, isPy27
 , isPyPy
 }:
 
@@ -21,11 +21,11 @@ buildPythonPackage rec {
   doCheck = false;
 
   propagatedBuildInputs = [ ruamel_base ]
-    ++ lib.optional (!isPy3k) ruamel_ordereddict
+    ++ lib.optional isPy27 ruamel_ordereddict
     ++ lib.optional (!isPyPy) ruamel_yaml_clib;
 
   # causes namespace clash on py27
-  dontUsePythonImportsCheck = !isPy3k;
+  dontUsePythonImportsCheck = isPy27;
   pythonImportsCheck = [
     "ruamel.yaml"
     "ruamel.base"
@@ -35,6 +35,6 @@ buildPythonPackage rec {
     description = "YAML parser/emitter that supports roundtrip preservation of comments, seq/map flow style, and map key order";
     homepage = "https://sourceforge.net/projects/ruamel-yaml/";
     license = licenses.mit;
+    maintainers = with maintainers; [ SuperSandro2000 ];
   };
-
 }
diff --git a/pkgs/development/python-modules/ruamel_yaml/default.nix b/pkgs/development/python-modules/ruamel_yaml/default.nix
index efd418e454d4..eeb200b57b47 100644
--- a/pkgs/development/python-modules/ruamel_yaml/default.nix
+++ b/pkgs/development/python-modules/ruamel_yaml/default.nix
@@ -2,9 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , ruamel_base
-, ruamel_ordereddict ? null
-, ruamel_yaml_clib ? null
-, isPy3k
+, ruamel_yaml_clib
 , isPyPy
 }:
 
@@ -21,11 +19,8 @@ buildPythonPackage rec {
   doCheck = false;
 
   propagatedBuildInputs = [ ruamel_base ]
-    ++ lib.optional (!isPy3k) ruamel_ordereddict
     ++ lib.optional (!isPyPy) ruamel_yaml_clib;
 
-  # causes namespace clash on py27
-  dontUsePythonImportsCheck = !isPy3k;
   pythonImportsCheck = [
     "ruamel.yaml"
     "ruamel.base"
@@ -35,6 +30,6 @@ buildPythonPackage rec {
     description = "YAML parser/emitter that supports roundtrip preservation of comments, seq/map flow style, and map key order";
     homepage = "https://sourceforge.net/projects/ruamel-yaml/";
     license = licenses.mit;
+    maintainers = with maintainers; [ SuperSandro2000 ];
   };
-
 }
