From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python310Packages.papermill: convert to pytestCheckHook, remove pytest-cov, black
Date: Tue, 28 Jun 2022 15:52:13 +0000
Message-ID: <179455.patch.b68f51151277@nixpkgs.nixlore.dev>
In-Reply-To: <179455@nixpkgs.nixlore.dev>
References: <179455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179455/commits/b68f51151277de47d53c01af8ef8aa9276b91d63
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/papermill/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/papermill/default.nix b/pkgs/development/python-modules/papermill/default.nix
index 5c30e14db74b..c9ef2298559f 100644
--- a/pkgs/development/python-modules/papermill/default.nix
+++ b/pkgs/development/python-modules/papermill/default.nix
@@ -15,11 +15,9 @@
 , entrypoints
 , tenacity
 , futures ? null
-, black
 , backports_tempfile
 , isPy27
-, pytest
-, pytest-cov
+, pytestCheckHook
 , pytest-mock
 }:
 
@@ -46,20 +44,18 @@ buildPythonPackage rec {
     requests
     entrypoints
     tenacity
-    black
   ] ++ lib.optionals isPy27 [
     futures
     backports_tempfile
   ];
 
   checkInputs = [
-    pytest
-    pytest-cov
+    pytestCheckHook
     pytest-mock
   ];
 
-  checkPhase = ''
-    HOME=$(mktemp -d) pytest
+  preCheck = ''
+    export HOME=$(mktemp -d)
   '';
 
   # the test suite depends on cloud resources azure/aws
