From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.asn1: add changelog to meta
Date: Wed, 18 Jan 2023 22:48:11 +0000
Message-ID: <211470.patch.715e04a72a9b@nixpkgs.nixlore.dev>
In-Reply-To: <211470@nixpkgs.nixlore.dev>
References: <211470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211470/commits/715e04a72a9b2f7f0e92b24cdce03b4b5d802894
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asn1/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/asn1/default.nix b/pkgs/development/python-modules/asn1/default.nix
index 7e1b8834cd0e..3eb4c3484894 100644
--- a/pkgs/development/python-modules/asn1/default.nix
+++ b/pkgs/development/python-modules/asn1/default.nix
@@ -9,14 +9,15 @@
 buildPythonPackage rec {
   pname = "asn1";
   version = "2.6.0";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "andrivet";
     repo = "python-asn1";
-    rev = "v${version}";
-    sha256 = "sha256-oz9xZhFU4himXttVtfW6tTn7lfB0c7MlgxtbKxdJtUA=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-oz9xZhFU4himXttVtfW6tTn7lfB0c7MlgxtbKxdJtUA=";
   };
 
   propagatedBuildInputs = [
@@ -32,13 +33,18 @@ buildPythonPackage rec {
       --replace "enum-compat" ""
   '';
 
-  pytestFlagsArray = [ "tests/test_asn1.py" ];
+  pytestFlagsArray = [
+    "tests/test_asn1.py"
+  ];
 
-  pythonImportsCheck = [ "asn1" ];
+  pythonImportsCheck = [
+    "asn1"
+  ];
 
   meta = with lib; {
     description = "Python ASN.1 encoder and decoder";
     homepage = "https://github.com/andrivet/python-asn1";
+    changelog = "https://github.com/andrivet/python-asn1/blob/v${version}/CHANGELOG.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
