From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.nested-lookup: 0.2.23 -> unstable-2022-07-23
Date: Sat, 03 Sep 2022 10:51:59 +0000
Message-ID: <189581.patch.1dd63387a374@nixpkgs.nixlore.dev>
In-Reply-To: <189581@nixpkgs.nixlore.dev>
References: <189581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189581/commits/1dd63387a37402084ea37bc1b539b11413ae1afc
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nested-lookup/default.nix      | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/nested-lookup/default.nix b/pkgs/development/python-modules/nested-lookup/default.nix
index 7e56158ff145..ee426af10df1 100644
--- a/pkgs/development/python-modules/nested-lookup/default.nix
+++ b/pkgs/development/python-modules/nested-lookup/default.nix
@@ -1,5 +1,5 @@
 { buildPythonPackage
-, fetchFromGitHub
+, fetchFromGitLab
 , lib
 , pytestCheckHook
 , six
@@ -7,14 +7,15 @@
 
 buildPythonPackage rec {
   pname = "nested-lookup";
-  version = "0.2.23";
+  version = "0.2.25";
 
-  src = fetchFromGitHub {
-    owner = "russellballestrini";
+  src = fetchFromGitLab {
+    domain = "git.unturf.com";
+    owner = "python";
     repo = "nested-lookup";
     # https://github.com/russellballestrini/nested-lookup/issues/47
-    rev = "c1b0421479efa378545bc71efa3b72882e8fec17";
-    sha256 = "sha256-jgfYLSsFLQSsOH4NzbDPKFIG+tWWZ1zTWcZEaX2lthg=";
+    rev = "279dcb418923f445b2c8aa0c21ebd4dc2d70dcd8";
+    hash = "sha256-4WLqwI5riSWEdaobtEAtnxHWsWTGYFIRhSiFwBpS694=";
   };
 
   propagatedBuildInputs = [
@@ -29,7 +30,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python functions for working with deeply nested documents (lists and dicts)";
-    homepage = "https://github.com/russellballestrini/nested-lookup";
+    homepage = "https://git.unturf.com/python/nested-lookup";
     license = licenses.publicDomain;
     maintainers = with maintainers; [ tboerger ];
   };
