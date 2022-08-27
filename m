From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.asn1tools: 0.163.0 -> 0.164.0
Date: Sat, 27 Aug 2022 09:08:03 +0000
Message-ID: <188475.patch.6ccadbb85fac@nixpkgs.nixlore.dev>
In-Reply-To: <188475@nixpkgs.nixlore.dev>
References: <188475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188475/commits/6ccadbb85fac191bd8e6771ea5f21e14c35ff0e2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asn1tools/default.nix           | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/asn1tools/default.nix b/pkgs/development/python-modules/asn1tools/default.nix
index bba82425cc05..9168d9dcb43f 100644
--- a/pkgs/development/python-modules/asn1tools/default.nix
+++ b/pkgs/development/python-modules/asn1tools/default.nix
@@ -6,17 +6,21 @@
 , prompt-toolkit
 , pyparsing
 , python
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "asn1tools";
-  version = "0.163.0";
+  version = "0.164.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "eerimoq";
     repo = "asn1tools";
-    rev = "v${version}";
-    sha256 = "sha256-sbwwbwkhlZvCb2emuw1FTBj5pnv9SOtHpAcYPSQqIvM=";
+    rev = version;
+    hash= "sha256-sbwwbwkhlZvCb2emuw1FTBj5pnv9SOtHpAcYPSQqIvM=";
   };
 
   propagatedBuildInputs = [
@@ -30,7 +34,9 @@ buildPythonPackage rec {
     ${python.interpreter} setup.py test
   '';
 
-  pythonImportsCheck = [ "asn1tools" ];
+  pythonImportsCheck = [
+    "asn1tools"
+  ];
 
   meta = with lib; {
     description = "ASN.1 parsing, encoding and decoding";
