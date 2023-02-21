From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python310Packages.typish: disable failing test on Python 3.11
Date: Tue, 21 Feb 2023 11:54:54 +0000
Message-ID: <217495.patch.c9fb0b33d722@nixpkgs.nixlore.dev>
In-Reply-To: <217495@nixpkgs.nixlore.dev>
References: <217495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217495/commits/c9fb0b33d722be28a53bb07deeb34bfef96ced37
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typish/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/typish/default.nix b/pkgs/development/python-modules/typish/default.nix
index 63fce293d671..c05518c257f0 100644
--- a/pkgs/development/python-modules/typish/default.nix
+++ b/pkgs/development/python-modules/typish/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , numpy
 , pytestCheckHook
+, pythonAtLeast
 , pythonOlder
 }:
 
@@ -31,6 +32,11 @@ buildPythonPackage rec {
     "tests/functions/test_instance_of.py"
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.11") [
+    # https://github.com/ramonhagenaars/typish/issues/32
+    "test_get_origin"
+  ];
+
   pythonImportsCheck = [
     "typish"
   ];
