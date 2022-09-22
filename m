From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.msal: update substituteInPlace
Date: Thu, 22 Sep 2022 07:56:20 +0000
Message-ID: <192397.patch.32c7454af4ab@nixpkgs.nixlore.dev>
In-Reply-To: <192397@nixpkgs.nixlore.dev>
References: <192397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192397/commits/32c7454af4ab5fb764168e3a6430431e6708dd1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on older Python releases
---
 .../python-modules/msal/default.nix           | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/msal/default.nix b/pkgs/development/python-modules/msal/default.nix
index 32e0aebd62f9..f50818f5587d 100644
--- a/pkgs/development/python-modules/msal/default.nix
+++ b/pkgs/development/python-modules/msal/default.nix
@@ -1,19 +1,21 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchPypi
-, lib
-
-# pythonPackages
 , pyjwt
+, pythonOlder
 , requests
 }:
 
 buildPythonPackage rec {
   pname = "msal";
   version = "1.19.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-ZeMp1py/5Iuz3TI2se+OTMkfhpY3YGwYTiJ+htKwYp0=";
+    hash = "sha256-ZeMp1py/5Iuz3TI2se+OTMkfhpY3YGwYTiJ+htKwYp0=";
   };
 
   propagatedBuildInputs = [
@@ -21,21 +23,21 @@ buildPythonPackage rec {
     requests
   ];
 
-  # we already have cryptography included, version bounds are causing issues
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "PyJWT[crypto]>=1.0.0,<3" "PyJWT" \
-      --replace "cryptography>=0.6,<38" "cryptography"
+      --replace "PyJWT[crypto]>=1.0.0,<3" "PyJWT"
   '';
 
   # Tests assume Network Connectivity:
   # https://github.com/AzureAD/microsoft-authentication-library-for-python/blob/e2958961e8ec16d0af4199f60c36c3f913497e48/tests/test_authority.py#L73
   doCheck = false;
 
-  pythonImportsCheck = [ "msal" ];
+  pythonImportsCheck = [
+    "msal"
+  ];
 
   meta = with lib; {
-    description = "The Microsoft Authentication Library (MSAL) for Python library enables your app to access the Microsoft Cloud by supporting authentication of users with Microsoft Azure Active Directory accounts (AAD) and Microsoft Accounts (MSA) using industry standard OAuth2 and OpenID Connect";
+    description = "Library to access the Microsoft Cloud by supporting authentication of users with Microsoft Azure Active Directory accounts (AAD) and Microsoft Accounts (MSA) using industry standard OAuth2 and OpenID Connect";
     homepage = "https://github.com/AzureAD/microsoft-authentication-library-for-python";
     license = licenses.mit;
     maintainers = with maintainers; [ kamadorueda ];
