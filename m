From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.python-keycloak: disable on older Python releases
Date: Wed, 26 Oct 2022 11:39:08 +0000
Message-ID: <197892.patch.828e14c52d84@nixpkgs.nixlore.dev>
In-Reply-To: <197892@nixpkgs.nixlore.dev>
References: <197892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197892/commits/828e14c52d84fec7c53f0207f185c8bccb4710d6
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-keycloak/default.nix  | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-keycloak/default.nix b/pkgs/development/python-modules/python-keycloak/default.nix
index d39e1085c78f..ea96e00abeaf 100644
--- a/pkgs/development/python-modules/python-keycloak/default.nix
+++ b/pkgs/development/python-modules/python-keycloak/default.nix
@@ -1,11 +1,12 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, poetry-core
+, python-jose
+, pythonOlder
 , requests
 , requests-toolbelt
 , urllib3
-, python-jose
-, poetry-core
 }:
 
 buildPythonPackage rec {
@@ -13,11 +14,13 @@ buildPythonPackage rec {
   version = "2.6.0";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "marcospereirampj";
     repo = "python-keycloak";
     rev = "v${version}";
-    sha256 = "sha256-cuj0gJlZDkbJ2HRSMcQvO4nxpjw65CKGEpWCL5sucvg=";
+    hash = "sha256-cuj0gJlZDkbJ2HRSMcQvO4nxpjw65CKGEpWCL5sucvg=";
   };
 
   postPatch = ''
@@ -36,8 +39,12 @@ buildPythonPackage rec {
     requests-toolbelt
   ];
 
-  doTest = false;  # test fixtures require a running keycloak instance
-  pythonImportsCheck = [ "keycloak" ];
+  # Test fixtures require a running keycloak instance
+  doTest = false;
+
+  pythonImportsCheck = [
+    "keycloak"
+  ];
 
   meta = with lib; {
     description = "Provides access to the Keycloak API";
