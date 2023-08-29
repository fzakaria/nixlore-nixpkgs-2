From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.us: enable tests
Date: Tue, 29 Aug 2023 04:44:21 +0000
Message-ID: <252076.patch.139db136bc56@nixpkgs.nixlore.dev>
In-Reply-To: <252076@nixpkgs.nixlore.dev>
References: <252076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252076/commits/139db136bc56f811fd28d9d0430a61ffe624450d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 .../development/python-modules/us/default.nix | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/us/default.nix b/pkgs/development/python-modules/us/default.nix
index 9dbc28c8c3631..e489879bd5023 100644
--- a/pkgs/development/python-modules/us/default.nix
+++ b/pkgs/development/python-modules/us/default.nix
@@ -2,6 +2,9 @@
 , buildPythonPackage
 , fetchPypi
 , jellyfish
+, pytestCheckHook
+, pythonOlder
+, pytz
 }:
 
 buildPythonPackage rec {
@@ -16,8 +19,8 @@ buildPythonPackage rec {
     hash = "sha256-40eWPo0kocp0N69EP6aFkXdoR7UMhlDY7w61NILnBcI=";
   };
 
-  # Upstream spins jellyfish
   postPatch = ''
+    # Upstream spins jellyfish
     substituteInPlace setup.py \
       --replace "jellyfish==" "jellyfish>="
   '';
@@ -26,16 +29,22 @@ buildPythonPackage rec {
     jellyfish
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytz
+  ];
 
-  doCheck = false; # pypi version doesn't include tests
+  pythonImportsCheck = [
+    "us"
+  ];
 
   meta = with lib; {
     description = "A package for easily working with US and state metadata";
     longDescription = ''
-    all US states and territories, postal abbreviations, Associated Press style
-    abbreviations, FIPS codes, capitals, years of statehood, time zones, phonetic
-    state name lookup, is contiguous or continental, URLs to shapefiles for state,
-    census, congressional districts, counties, and census tracts
+      All US states and territories, postal abbreviations, Associated Press style
+      abbreviations, FIPS codes, capitals, years of statehood, time zones, phonetic
+      state name lookup, is contiguous or continental, URLs to shapefiles for state,
+      census, congressional districts, counties, and census tracts.
     '';
     homepage = "https://github.com/unitedstates/python-us/";
     license = licenses.bsd3;
