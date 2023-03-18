From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pypy3Packages.six: Disable test that loads native library
Date: Sat, 18 Mar 2023 09:02:18 +0000
Message-ID: <221792.patch.fb16963fded3@nixpkgs.nixlore.dev>
In-Reply-To: <221792@nixpkgs.nixlore.dev>
References: <221792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221792/commits/fb16963fded3c3be137823e70252aab1587b273e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
for c in ['5.3', '5.2', '5.1', '5.0', '4.9', '4.8', '4.7', '4.6', '4.5']:
    libpath = ctypes.util.find_library('db-%s' % c)
    if libpath:
        break
else:
    raise ModuleNotFoundError("Cannot find dbm library", name='_dbm')
    ModuleNotFoundError: Cannot find dbm find_library
```
---
 pkgs/development/python-modules/six/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/six/default.nix b/pkgs/development/python-modules/six/default.nix
index 775dd4b3992e..afaedae9529e 100644
--- a/pkgs/development/python-modules/six/default.nix
+++ b/pkgs/development/python-modules/six/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPyPy
 , pytestCheckHook
 }:
 
@@ -19,6 +20,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlagsArray = if isPyPy then [
+    # uses ctypes to find native library
+    "--deselect=test_six.py::test_move_items"
+  ] else null;
+
   pythonImportsCheck = [ "six" ];
 
   meta = {
