From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.modeled: adjust dependency name
Date: Tue, 26 Apr 2022 22:03:38 +0000
Message-ID: <170517.patch.845fb25789e2@nixpkgs.nixlore.dev>
In-Reply-To: <170517@nixpkgs.nixlore.dev>
References: <170517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170517/commits/845fb25789e207861b8bccb3f91420ab46be722a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/modeled/default.nix        | 39 +++++++++++++++----
 1 file changed, 31 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/modeled/default.nix b/pkgs/development/python-modules/modeled/default.nix
index c49077d2181b..7c482b82d643 100644
--- a/pkgs/development/python-modules/modeled/default.nix
+++ b/pkgs/development/python-modules/modeled/default.nix
@@ -1,16 +1,20 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, zetup
-, six
 , moretools
 , path
 , pytestCheckHook
+, pythonOlder
+, six
+, zetup
 }:
 
 buildPythonPackage rec {
   pname = "modeled";
   version = "0.1.8";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     extension = "zip";
@@ -18,18 +22,37 @@ buildPythonPackage rec {
     sha256 = "1wcl3r02q10gxy4xw7g8x2wg2sx4sbawzbfcl7a5xdydrxl4r4v4";
   };
 
-  buildInputs = [ zetup ];
+  buildInputs = [
+    zetup
+  ];
+
+  propagatedBuildInputs = [
+    moretools
+    path
+    six
+  ];
 
-  propagatedBuildInputs = [ six moretools path ];
+  checkInputs = [
+    pytestCheckHook
+  ];
 
-  checkInputs = [ pytestCheckHook ];
+  postPatch = ''
+    # path.py was renamed to path
+    substituteInPlace requirements.txt \
+      --replace "path.py" "path"
+    # Issue with module name detection (path.py)
+    substituteInPlace modeled/__init__.py  \
+      --replace "__import__('zetup').annotate(__name__)" ""
+  '';
 
-  pythonImportsCheck = [ "modeled" ];
+  pythonImportsCheck = [
+    "modeled"
+  ];
 
   meta = with lib; {
     description = "Universal data modeling for Python";
     homepage = "https://github.com/modeled/modeled";
-    license = licenses.lgpl3Only;
-    maintainers = [ maintainers.costrouc ];
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ costrouc ];
   };
 }
