From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.apricot-select: 0.5.0 -> 0.6.1
Date: Sat, 19 Aug 2023 09:17:21 +0000
Message-ID: <250148.patch.4e8cabf0a9cd@nixpkgs.nixlore.dev>
In-Reply-To: <250148@nixpkgs.nixlore.dev>
References: <250148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250148/commits/4e8cabf0a9cdeeb2496d66a27946ea95e1c7843b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apricot-select/default.nix            | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/apricot-select/default.nix b/pkgs/development/python-modules/apricot-select/default.nix
index be0a87d5a937..f25cb4f2d91e 100644
--- a/pkgs/development/python-modules/apricot-select/default.nix
+++ b/pkgs/development/python-modules/apricot-select/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, nose
 , numba
 , numpy
 , pytestCheckHook
@@ -12,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "apricot-select";
-  version = "0.5.0";
+  version = "0.6.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,8 +21,9 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jmschrei";
     repo = "apricot";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-1EQW44SWn8GBrIYl1yhzM5yNRjYKQKBa9eImp8kiXFg=";
+    # https://github.com/jmschrei/apricot/issues/38
+    rev = "7389a81cfa56a1abff17ffea64c244818c943df4";
+    hash = "sha256-ChfYDlGW7OrLVuVxp/n09zCzSEP9F4/UyOJnh5nIGvk=";
   };
 
   propagatedBuildInputs = [
@@ -33,6 +35,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    nose
     pytestCheckHook
   ];
 
