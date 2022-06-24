From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.py-canary: 0.5.2 -> 0.5.3
Date: Fri, 24 Jun 2022 08:52:23 +0000
Message-ID: <178850.patch.b65cd9adff7f@nixpkgs.nixlore.dev>
In-Reply-To: <178850@nixpkgs.nixlore.dev>
References: <178850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178850/commits/b65cd9adff7f98d5cb5c14236a9cabdc211cc61e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-canary/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-canary/default.nix b/pkgs/development/python-modules/py-canary/default.nix
index 6685d245833f..68a33ae11173 100644
--- a/pkgs/development/python-modules/py-canary/default.nix
+++ b/pkgs/development/python-modules/py-canary/default.nix
@@ -10,8 +10,8 @@
 
 buildPythonPackage rec {
   pname = "py-canary";
-  version = "0.5.2";
-  format = "setuptools";
+  version = "0.5.3";
+  format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "snjoetw";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-PE31J82Uc6mErnh7nQ1pkIjnMbuCnlYEX2R0azknMHQ=";
+    hash = "sha256-873XAf0jOX5pjrNRELEcTWCauk80FUYxTu7G7jc3MHE=";
   };
 
   propagatedBuildInputs = [
@@ -36,6 +36,11 @@ buildPythonPackage rec {
     "canary"
   ];
 
+  disabledTests = [
+    # Test requires network access
+    "test_location_with_motion_entry"
+  ];
+
   meta = with lib; {
     description = "Python package for Canary Security Camera";
     homepage = "https://github.com/snjoetw/py-canary";
