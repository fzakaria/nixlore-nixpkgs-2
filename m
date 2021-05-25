From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] Revert "python3Packages.pywemo: disable failing test"
Date: Tue, 25 May 2021 07:00:54 +0000
Message-ID: <124341.patch.813b3b2a0c7c@nixpkgs.nixlore.dev>
In-Reply-To: <124341@nixpkgs.nixlore.dev>
References: <124341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124341/commits/813b3b2a0c7ce01f6bd91751055e5d667acdf366
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 60c98baf17095794a5bf9219b3de843ae595ebca.

The original issue was a result of a libxml2 regression that has since
been fixed.
---
 pkgs/development/python-modules/pywemo/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/pywemo/default.nix b/pkgs/development/python-modules/pywemo/default.nix
index 7448f1f7f2c7..ceb190fe753a 100644
--- a/pkgs/development/python-modules/pywemo/default.nix
+++ b/pkgs/development/python-modules/pywemo/default.nix
@@ -47,11 +47,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # https://github.com/NixOS/nixpkgs/issues/124165
-    "test_bridge_getdevicestatus"
-  ];
-
   pythonImportsCheck = [ "pywemo" ];
 
   meta = with lib; {
