From: "JB Gosselin" <1536838+jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.okta: 2.9.2 -> 2.9.3
Date: Sun, 27 Aug 2023 16:24:17 +0000
Message-ID: <251803.patch.2e491a0e7f3b@nixpkgs.nixlore.dev>
In-Reply-To: <251803@nixpkgs.nixlore.dev>
References: <251803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251803/commits/2e491a0e7f3b70deb2da86316794e0bf5431a6d0
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/okta/default.nix           | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/okta/default.nix b/pkgs/development/python-modules/okta/default.nix
index f2e19e4a63403..448291bd325db 100644
--- a/pkgs/development/python-modules/okta/default.nix
+++ b/pkgs/development/python-modules/okta/default.nix
@@ -20,20 +20,30 @@
 , yarl
 }:
 
+let
+  aenum_fixed = aenum.overridePythonAttrs (oldAttrs: rec {
+    version = "3.1.11";
+    src = fetchPypi {
+      inherit (oldAttrs) pname;
+      inherit version;
+      hash = "sha256-rtLCc1R65yoNXuhpcZwCpkPaFr9QfICVj6rcfgOOP3M=";
+    };
+  });
+in
 buildPythonPackage rec {
   pname = "okta";
-  version = "2.9.2";
+  version = "2.9.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-kbzqriybzN/86vov3Q+kH2lj9plK1GzWPlc/Nc/nWF0=";
+    hash = "sha256-mOKVCRp8cLY7p0AVbvphWdB3II6eB6HlN8i1HrVUH+o=";
   };
 
   propagatedBuildInputs = [
-    aenum
+    aenum_fixed
     aiohttp
     flatdict
     pycryptodome
@@ -59,11 +69,6 @@ buildPythonPackage rec {
 
   disabledTests = [
     "test_client_raise_exception"
-    # vcr.errors.CannotOverwriteExistingCassetteException: Can't overwrite existing cassette
-    "test_get_org_contact_user"
-    "test_update_org_contact_user"
-    "test_get_role_subscription"
-    "test_subscribe_unsubscribe"
   ];
 
   pythonImportsCheck = [
