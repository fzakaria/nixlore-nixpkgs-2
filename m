From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/79] Revert "python3Packages.xmltodict: disable incompatible expat tests"
Date: Mon, 28 Feb 2022 09:24:31 +0000
Message-ID: <162184.patch.784be1125953@nixpkgs.nixlore.dev>
In-Reply-To: <162184@nixpkgs.nixlore.dev>
References: <162184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162184/commits/784be1125953ee643511a80e7fa23074c6f1f2b0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5b8af8ce590df0a81; or cherry-picks c18eab5a31b.
---
 .../development/python-modules/xmltodict/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/xmltodict/default.nix b/pkgs/development/python-modules/xmltodict/default.nix
index 13cc5b89c2a2..790aaec3ce3d 100644
--- a/pkgs/development/python-modules/xmltodict/default.nix
+++ b/pkgs/development/python-modules/xmltodict/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , coverage
-, pytestCheckHook
+, nose
 }:
 
 buildPythonPackage rec {
@@ -14,13 +14,11 @@ buildPythonPackage rec {
     sha256 = "50d8c638ed7ecb88d90561beedbf720c9b4e851a9fa6c47ebd64e99d166d8a21";
   };
 
-  checkInputs = [ coverage pytestCheckHook ];
+  checkInputs = [ coverage nose ];
 
-  disabledTests = [
-    # incompatibilities with security fixes: https://github.com/martinblech/xmltodict/issues/289
-    "test_namespace_collapse"
-    "test_namespace_support"
-  ];
+  checkPhase = ''
+    nosetests
+  '';
 
   meta = {
     description = "Makes working with XML feel like you are working with JSON";
