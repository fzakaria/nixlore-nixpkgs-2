From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.typing-inspect: fix build for Python > 3.9
Date: Thu, 04 Mar 2021 18:13:14 +0000
Message-ID: <115114.patch.00f033ad8381@nixpkgs.nixlore.dev>
In-Reply-To: <115114@nixpkgs.nixlore.dev>
References: <115114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115114/commits/00f033ad8381749843f2ad49393533eae78038b8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typing-inspect/default.nix | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/typing-inspect/default.nix b/pkgs/development/python-modules/typing-inspect/default.nix
index 569096cb466c..63a116253d89 100644
--- a/pkgs/development/python-modules/typing-inspect/default.nix
+++ b/pkgs/development/python-modules/typing-inspect/default.nix
@@ -1,9 +1,11 @@
 { lib
 , buildPythonPackage
+, fetchpatch
 , fetchPypi
-, typing-extensions
 , mypy-extensions
-, isPy39
+, pytestCheckHook
+, typing-extensions
+, pythonAtLeast
 }:
 
 buildPythonPackage rec {
@@ -16,16 +18,26 @@ buildPythonPackage rec {
     sha256 = "1dzs9a1pr23dhbvmnvms2jv7l7jk26023g5ysf0zvnq8b791s6wg";
   };
 
+  patches = lib.optional (pythonAtLeast "3.9") [
+    (fetchpatch {
+      name = "fix-for-py39.patch";
+      url = "https://github.com/ilevkivskyi/typing_inspect/commit/16919e21936179e53df2f376c8b59b5fc44bd2dd.patch";
+      sha256 = "17gvha4z685q04lvy8r0xhddhvqh1bfk1avs5jqbwislpsd83396";
+    })
+  ];
+
   propagatedBuildInputs = [
-    typing-extensions
     mypy-extensions
+    pytestCheckHook
+    typing-extensions
   ];
 
+  pythonImportsCheck = [ "typing_inspect" ];
+
   meta = with lib; {
     description = "Runtime inspection utilities for Python typing module";
     homepage = "https://github.com/ilevkivskyi/typing_inspect";
     license = licenses.mit;
     maintainers = with maintainers; [ albakham ];
-    broken = isPy39;  # see https://github.com/ilevkivskyi/typing_inspect/issues/65
   };
 }
