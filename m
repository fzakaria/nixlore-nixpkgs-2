From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.certipy-ad: 4.4.0 -> 4.5.1
Date: Mon, 03 Jul 2023 11:01:18 +0000
Message-ID: <241263.patch.4e1fe7846410@nixpkgs.nixlore.dev>
In-Reply-To: <241263@nixpkgs.nixlore.dev>
References: <241263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241263/commits/4e1fe7846410ada22e1ea9e0497ba002f4246d1f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ly4k/Certipy/releases/tag/4.5.1
---
 .../python-modules/certipy-ad/default.nix            | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/certipy-ad/default.nix b/pkgs/development/python-modules/certipy-ad/default.nix
index 3f97d996bdfb..4efedc3ddc93 100644
--- a/pkgs/development/python-modules/certipy-ad/default.nix
+++ b/pkgs/development/python-modules/certipy-ad/default.nix
@@ -1,6 +1,7 @@
 { lib
 , asn1crypto
 , buildPythonPackage
+, cryptography
 , dnspython
 , dsinternals
 , fetchFromGitHub
@@ -10,12 +11,14 @@
 , pycryptodome
 , pyopenssl
 , pythonOlder
+, requests
 , requests_ntlm
+, unicrypto
 }:
 
 buildPythonPackage rec {
   pname = "certipy-ad";
-  version = "4.4.0";
+  version = "4.5.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +27,7 @@ buildPythonPackage rec {
     owner = "ly4k";
     repo = "Certipy";
     rev = "refs/tags/${version}";
-    hash = "sha256-llLGr9IpuXQYIN2WaOkvfE2dAZb3PMVlNmketUpuyDI=";
+    hash = "sha256-OxSTg9yFzyiAnRUcSTG5EzFk5ForzEVt/tUyi+cz9XI=";
   };
 
   postPatch = ''
@@ -35,14 +38,17 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     asn1crypto
+    cryptography
     dnspython
     dsinternals
     impacket
-    pyopenssl
     ldap3
     pyasn1
     pycryptodome
+    pyopenssl
+    requests
     requests_ntlm
+    unicrypto
   ];
 
   # Project has no tests
