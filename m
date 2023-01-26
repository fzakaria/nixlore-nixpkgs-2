From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.lazy_import: disable failing tests
Date: Thu, 26 Jan 2023 18:59:03 +0000
Message-ID: <212823.patch.4870cc2fc63c@nixpkgs.nixlore.dev>
In-Reply-To: <212823@nixpkgs.nixlore.dev>
References: <212823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212823/commits/4870cc2fc63c5b7e188bb583f0b173c0585bd106
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lazy_import/default.nix    | 60 ++++++++++++++-----
 1 file changed, 44 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/lazy_import/default.nix b/pkgs/development/python-modules/lazy_import/default.nix
index 00766ffc1db4..e7aa8aab894e 100644
--- a/pkgs/development/python-modules/lazy_import/default.nix
+++ b/pkgs/development/python-modules/lazy_import/default.nix
@@ -1,35 +1,63 @@
-{ lib, buildPythonPackage, fetchPypi
-, pytest
+{ lib
+, buildPythonPackage
+, fetchPypi
 , pytest-xdist
-, six }:
+, pytestCheckHook
+, pythonOlder
+, six
+}:
 
 buildPythonPackage rec {
-  pname = "lazy_import";
+  pname = "lazy-import";
   version = "0.2.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "0gca9xj60qr3aprj9qdc66crr4r7hl8wzv6gc9y40nclazwawj91";
+    pname = "lazy_import";
+    inherit version;
+    hash = "sha256-IUmu+FeUWUB8Ys/szxGFJ5OcmTGs4STzVSNjYGRPij0=";
   };
 
+  propagatedBuildInputs = [
+    six
+  ];
+
   nativeCheckInputs = [
-    pytest
     pytest-xdist
+    pytestCheckHook
   ];
 
-  propagatedBuildInputs = [
-    six
+  pythonImportsCheck = [
+    "lazy_import"
   ];
 
-  checkPhase = ''
-    cd lazy_import
-    pytest --boxed
-  '';
+  disabledTests = [
+    # Disable obsolete test parts (--boxed was replace by --forked)
+    "distutils"
+    "sched-errors12-fn1-lazy_callable"
+    "sched-errors13-fn1-lazy_callable"
+    "sched-errors14-fn1-lazy_callable"
+    "sched-errors15-fn1-lazy_callable"
+    "sched-errors16-fn1-lazy_callable"
+    "sched-errors17-fn1-lazy_callable"
+    "sched-errors18-cnames18-lazy_callable"
+    "sched-errors19-cnames19-lazy_callable"
+    "sched-errors20-cnames20-lazy_callable"
+    "sched-errors21-cnames21-lazy_callable"
+    "sched-errors22-cnames22-lazy_callable"
+    "sched-errors23-cnames23-lazy_callable"
+    "sched-None-cnames6-lazy_callable"
+    "sched-None-fn1-lazy_callable1"
+    "test_callable_missing"
+  ];
 
   meta = with lib; {
-    description = "lazy_import provides a set of functions that load modules, and related attributes, in a lazy fashion.";
+    description = "Module that load modules, and related attributes, in a lazy fashion";
     homepage = "https://github.com/mnmelo/lazy_import";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.marenz ];
+    changelog = "https://github.com/mnmelo/lazy_import/blob/v${version}/CHANGELOG";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ marenz ];
   };
 }
