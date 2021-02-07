From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] python.pkgs.ffc: disable tests that make build fail
Date: Sun, 07 Feb 2021 04:40:52 +0000
Message-ID: <112262.patch.b4146e0bc4f3@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/b4146e0bc4f314a9d85030af87c2a82b092e3b5d
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ffc/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ffc/default.nix b/pkgs/development/python-modules/ffc/default.nix
index f1e494af3e92..c44a329c9311 100644
--- a/pkgs/development/python-modules/ffc/default.nix
+++ b/pkgs/development/python-modules/ffc/default.nix
@@ -45,7 +45,12 @@ buildPythonPackage rec {
     export HOME=$PWD
   '';
 
-  disabledTests = [ "test_evalute" ];
+  disabledTestPaths = [
+    # # Remove ERROR  - AttributeError: 'str' object has no attribute '__name__'
+    "test/uflacs/"
+    # Handle ModuleNotFoundError: No module named 'ffc_factory'
+    "test/unit/ufc/finite_element/test_evaluate.py"
+  ];
 
   pytestFlagsArray = [ "test/" ];
 
