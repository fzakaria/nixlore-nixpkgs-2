From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.simple-salesforce: add pyjwt as input
Date: Sun, 23 Apr 2023 12:12:18 +0000
Message-ID: <227792.patch.37142a9703bb@nixpkgs.nixlore.dev>
In-Reply-To: <227792@nixpkgs.nixlore.dev>
References: <227792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227792/commits/37142a9703bb1b65b49764d0c21bded2fdb6bfcf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simple-salesforce/default.nix           | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/simple-salesforce/default.nix b/pkgs/development/python-modules/simple-salesforce/default.nix
index 9facb239f4cb..dc080836b737 100644
--- a/pkgs/development/python-modules/simple-salesforce/default.nix
+++ b/pkgs/development/python-modules/simple-salesforce/default.nix
@@ -4,6 +4,7 @@
 , authlib
 , requests
 , nose
+, pyjwt
 , pythonOlder
 , pytz
 , responses
@@ -26,6 +27,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     authlib
+    pyjwt
     requests
     zeep
   ];
@@ -42,9 +44,14 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
+  pythonImportsCheck = [
+    "simple_salesforce"
+  ];
+
   meta = with lib; {
     description = "A very simple Salesforce.com REST API client for Python";
     homepage = "https://github.com/simple-salesforce/simple-salesforce";
+    changelog = "https://github.com/simple-salesforce/simple-salesforce/blob/v${version}/CHANGES";
     license = licenses.asl20;
     maintainers = with maintainers; [ costrouc ];
   };
