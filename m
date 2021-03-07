From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/81] pythonPackages.ignite: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:27 +0000
Message-ID: <115303.patch.272a46b0ae15@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/272a46b0ae159717156cd80c3dd9ec0a8b7d984f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ignite/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ignite/default.nix b/pkgs/development/python-modules/ignite/default.nix
index 307c25e724ee..2d2e1d5820cf 100644
--- a/pkgs/development/python-modules/ignite/default.nix
+++ b/pkgs/development/python-modules/ignite/default.nix
@@ -29,14 +29,15 @@ buildPythonPackage rec {
   # runs succesfully in 3.9, however, async isn't correctly closed so it will fail after test suite.
   doCheck = pythonOlder "3.9";
 
+  pytestFlagsArray = [ "tests/" ];
+
   # Some packages are not in NixPkgs; other tests try to build distributed
   # models, which doesn't work in the sandbox.
   # avoid tests which need special packages
-  pytestFlagsArray = [
-    "--ignore=tests/ignite/contrib/handlers/test_trains_logger.py"
-    "--ignore=tests/ignite/metrics/test_dill.py"
-    "--ignore=tests/ignite/metrics/test_ssim.py"
-    "tests/"
+  disabledTestPaths = [
+    "tests/ignite/contrib/handlers/test_trains_logger.py"
+    "tests/ignite/metrics/test_dill.py"
+    "tests/ignite/metrics/test_ssim.py"
   ];
 
   # disable tests which need specific packages
