From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] Revert "python310Packages.caio: Disable failing test"
Date: Sat, 04 Mar 2023 01:47:18 +0000
Message-ID: <219444.patch.7c8ef2d9579a@nixpkgs.nixlore.dev>
In-Reply-To: <219444@nixpkgs.nixlore.dev>
References: <219444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219444/commits/7c8ef2d9579aa8a598dc175021bf6951935d689c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1837ae56a6f44b65ec24585d9cec7b0389ef8daf.

Reenable test, after reverting aiomisc bump.
---
 pkgs/development/python-modules/caio/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
index 6416c4d364ba..a7dcab5cacd4 100644
--- a/pkgs/development/python-modules/caio/default.nix
+++ b/pkgs/development/python-modules/caio/default.nix
@@ -25,11 +25,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # fixture 'loop' not found
-    "test_operations_cancel_cleanly"
-  ];
-
   pythonImportsCheck = [
     "caio"
   ];
