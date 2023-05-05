From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pytest-benchmark: disable tests broken on python 3.11
Date: Fri, 05 May 2023 19:09:28 +0000
Message-ID: <230170.patch.5f01ee56ee89@nixpkgs.nixlore.dev>
In-Reply-To: <230170@nixpkgs.nixlore.dev>
References: <230170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230170/commits/5f01ee56ee8999faa4949954fe51f672accb51e8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-benchmark/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
index 4117d2e658c5..135b0c2295e3 100644
--- a/pkgs/development/python-modules/pytest-benchmark/default.nix
+++ b/pkgs/development/python-modules/pytest-benchmark/default.nix
@@ -12,6 +12,7 @@
 , pytest
 , pytestCheckHook
 , pythonOlder
+, isPy311
 }:
 
 buildPythonPackage rec {
@@ -68,6 +69,12 @@ buildPythonPackage rec {
     "test_compare_2"
     "test_regression_checks"
     "test_rendering"
+  ]
+  # tests are broken in 3.11
+  # https://github.com/ionelmc/pytest-benchmark/issues/231
+  ++ lib.optionals isPy311 [
+    "test_abort_broken"
+    "test_clonefunc"
   ];
 
   meta = with lib; {
