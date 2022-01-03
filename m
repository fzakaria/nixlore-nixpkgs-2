From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typing-extensions: 3.10.0.2 -> 4.0.1
Date: Mon, 03 Jan 2022 19:46:07 +0000
Message-ID: <153381.patch.7794cc3bc6d8@nixpkgs.nixlore.dev>
In-Reply-To: <153381@nixpkgs.nixlore.dev>
References: <153381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153381/commits/7794cc3bc6d8f60d26be08dbeda11810743f16ba
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typing-extensions/default.nix             | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix
index 939ca25eb1a3..20ca07564470 100644
--- a/pkgs/development/python-modules/typing-extensions/default.nix
+++ b/pkgs/development/python-modules/typing-extensions/default.nix
@@ -1,24 +1,30 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder, isPy3k, python, typing }:
-let
-  testDir = if isPy3k then "src_py3" else "src_py2";
+{ buildPythonPackage
+, fetchPypi
+, lib
+, python
+, typing
+, flit-core
+}:
 
-in buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "typing_extensions";
-  version = "3.10.0.2";
+  version = "4.0.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "49f75d16ff11f1cd258e1b988ccff82a3ca5570217d7ad8c5f48205dd99a677e";
+    sha256 = "sha256-TKCR3qFJ+UXsVq+0ja5xTyHoaS7yKjlSI7zTKJYbag4=";
   };
 
-  checkInputs = lib.optional (pythonOlder "3.5") typing;
+  format = "pyproject";
 
-  # Error for Python3.6: ImportError: cannot import name 'ann_module'
-  # See https://github.com/python/typing/pull/280
-  doCheck = pythonOlder "3.6";
+  nativeBuildInputs = [ flit-core ];
+
+  checkInputs = [ typing ];
+
+  doCheck = true;
 
   checkPhase = ''
-    cd ${testDir}
+    cd src
     ${python.interpreter} -m unittest discover
   '';
 
