From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boofuzz: fix build on darwin
Date: Sun, 10 Jul 2022 11:54:09 +0000
Message-ID: <180982.patch.a44ff9f0f7eb@nixpkgs.nixlore.dev>
In-Reply-To: <180982@nixpkgs.nixlore.dev>
References: <180982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180982/commits/a44ff9f0f7ebe3da4f11aaa71e4d18bbd5943a5f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable tests that need network access.

(cherry picked from commit ed2b3201768ff0050fb60b30b4887db05f48657b)
---
 pkgs/tools/security/boofuzz/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/boofuzz/default.nix b/pkgs/tools/security/boofuzz/default.nix
index 61ba2136d794..220a372b2e9e 100644
--- a/pkgs/tools/security/boofuzz/default.nix
+++ b/pkgs/tools/security/boofuzz/default.nix
@@ -37,9 +37,10 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   disabledTests = [
-    # Tests require socket access
-    "test_raw_l2"
-    "test_raw_l3"
+    "TestNetworkMonitor"
+    "TestNoResponseFailure"
+    "TestProcessMonitor"
+    "TestSocketConnection"
   ];
 
   pythonImportsCheck = [
@@ -51,7 +52,5 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/jtpereyda/boofuzz";
     license = with licenses; [ gpl2Plus ];
     maintainers = with maintainers; [ fab ];
-    # FAILED unit_tests/test_monitors.py::TestProcessMonitor::test_set_options_persistent
-    broken = (stdenv.isDarwin && stdenv.isx86_64);
   };
 }
