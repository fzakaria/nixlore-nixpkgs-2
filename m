From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/79] pythonPackages.ntlm-auth: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 21:01:36 +0000
Message-ID: <115365.patch.58d194b1abbc@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/58d194b1abbcf6217e84a4df3accc335bb7ee316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ntlm-auth/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ntlm-auth/default.nix b/pkgs/development/python-modules/ntlm-auth/default.nix
index 080734bd25e8..c364596dc172 100644
--- a/pkgs/development/python-modules/ntlm-auth/default.nix
+++ b/pkgs/development/python-modules/ntlm-auth/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , mock
-, pytest
+, pytestCheckHook
 , requests
 , unittest2
 , six
@@ -19,13 +19,14 @@ buildPythonPackage rec {
     sha256 = "00dpf5bfsy07frsjihv1k10zmwcyq4bvkilbxha7h6nlwpcm2409";
   };
 
-  checkInputs = [ mock pytest requests unittest2 ];
   propagatedBuildInputs = [ six ];
 
+  checkInputs = [ mock pytestCheckHook requests unittest2 ];
+
   # Functional tests require networking
-  checkPhase = ''
-    py.test --ignore=tests/functional/test_iis.py
-  '';
+  disabledTestPaths = [
+    "tests/functional/test_iis.py"
+  ];
 
   meta = with lib; {
     description = "Calculates NTLM Authentication codes";
