From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] python.pkgs.fiat: use disabledTestPaths instead of disabledTests
Date: Sun, 07 Feb 2021 04:40:51 +0000
Message-ID: <112262.patch.cfc5413763ae@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/cfc5413763aed6a60c8fbcbedfb56f10e1c40e01
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fiat/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fiat/default.nix b/pkgs/development/python-modules/fiat/default.nix
index c48ea99cd465..8649c93955be 100644
--- a/pkgs/development/python-modules/fiat/default.nix
+++ b/pkgs/development/python-modules/fiat/default.nix
@@ -24,12 +24,12 @@ buildPythonPackage rec {
 
   checkInputs = [ pytestCheckHook ];
 
-  disabledTests = [
+  disabledTestPaths = [
     # Workaround pytest 4.6.3 issue.
     # See: https://bitbucket.org/fenics-project/fiat/pull-requests/59
-    "test_quadrature"
-    "test_reference_element"
-    "tes_fiat"
+    "test/unit/test_quadrature.py"
+    "test/unit/test_reference_element.py"
+    "test/unit/test_fiat.py"
   ];
 
   pytestFlagsArray = [ "test/unit/" ];
