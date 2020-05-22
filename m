From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Make dependencies dependent on python version
Date: Fri, 22 May 2020 16:09:39 +0000
Message-ID: <88613.patch.86218dbcdc00@nixpkgs.nixlore.dev>
In-Reply-To: <88613@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613/commits/86218dbcdc00ab17563514c1dd05971bbd9f5af8
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/virtualenv/default.nix      | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 1ed77df080af..c73d1339c72d 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -1,6 +1,7 @@
 { buildPythonPackage
 , fetchPypi
 , lib
+, pythonOlder
 , appdirs
 , contextlib2
 , distlib
@@ -22,16 +23,23 @@ buildPythonPackage rec {
 
   };
 
+  buildInputs = [
+    setuptools_scm
+  ];
+
   propagatedBuildInputs = [
     appdirs
-    contextlib2
     distlib
     filelock
-    importlib-metadata
-    importlib-resources
-    pathlib2
-    setuptools_scm
     six
+  ] ++ lib.optionals (pythonOlder "3.3") [
+    contextlib2
+  ] ++ lib.optionals (pythonOlder "3.4" && !lib.stdenv.isWindows) [
+    pathlib2
+  ] ++ lib.optionals (pythonOlder "3.7") [
+    importlib-resources
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    importlib-metadata
   ];
 
   meta = {
