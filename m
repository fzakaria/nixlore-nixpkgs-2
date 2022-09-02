From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.nested-lookup: 0.2.23 -> 0.2.25
Date: Fri, 02 Sep 2022 15:13:17 +0000
Message-ID: <189477.patch.ed585abd09f2@nixpkgs.nixlore.dev>
In-Reply-To: <189477@nixpkgs.nixlore.dev>
References: <189477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189477/commits/ed585abd09f28619b1c492cb6d1402c469a6afea
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nested-lookup/default.nix      | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/nested-lookup/default.nix b/pkgs/development/python-modules/nested-lookup/default.nix
index 7e56158ff145..660f26b4cdaf 100644
--- a/pkgs/development/python-modules/nested-lookup/default.nix
+++ b/pkgs/development/python-modules/nested-lookup/default.nix
@@ -1,5 +1,5 @@
 { buildPythonPackage
-, fetchFromGitHub
+, fetchPypi
 , lib
 , pytestCheckHook
 , six
@@ -7,14 +7,11 @@
 
 buildPythonPackage rec {
   pname = "nested-lookup";
-  version = "0.2.23";
+  version = "0.2.25";
 
-  src = fetchFromGitHub {
-    owner = "russellballestrini";
-    repo = "nested-lookup";
-    # https://github.com/russellballestrini/nested-lookup/issues/47
-    rev = "c1b0421479efa378545bc71efa3b72882e8fec17";
-    sha256 = "sha256-jgfYLSsFLQSsOH4NzbDPKFIG+tWWZ1zTWcZEaX2lthg=";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-b6gydIyQOB8ikdhQgJ4ySSUZ7l8lPWpay8Kdk37KAug=";
   };
 
   propagatedBuildInputs = [
@@ -29,7 +26,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python functions for working with deeply nested documents (lists and dicts)";
-    homepage = "https://github.com/russellballestrini/nested-lookup";
+    homepage = "https://git.unturf.com/python/nested-lookup";
     license = licenses.publicDomain;
     maintainers = with maintainers; [ tboerger ];
   };
