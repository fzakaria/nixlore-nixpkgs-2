From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.panflute: add pythonImportsCheck
Date: Sun, 10 Jul 2022 00:08:58 +0000
Message-ID: <180905.patch.259acf447a24@nixpkgs.nixlore.dev>
In-Reply-To: <180905@nixpkgs.nixlore.dev>
References: <180905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180905/commits/259acf447a247502bbf4cf00a858b0d3807c3540
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/panflute/default.nix         | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/panflute/default.nix b/pkgs/development/python-modules/panflute/default.nix
index 2e5cd4621c56..4e91756e647e 100644
--- a/pkgs/development/python-modules/panflute/default.nix
+++ b/pkgs/development/python-modules/panflute/default.nix
@@ -3,18 +3,19 @@
 , click
 , pyyaml
 , buildPythonPackage
-, isPy3k
+, pythonOlder
 }:
 
 buildPythonPackage rec{
-  version = "2.1.5";
   pname = "panflute";
+  version = "2.1.5";
+  format = "setuptools";
 
-  disabled = !isPy3k;
-
+  disabled = pythonOlder "3.7";
+ 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-7xHcWVoZh51PlonvmoOCBKJGNMpjT7z8jkoO1B65EqE=";
+    hash = "sha256-7xHcWVoZh51PlonvmoOCBKJGNMpjT7z8jkoO1B65EqE=";
   };
 
   propagatedBuildInputs = [
@@ -22,8 +23,12 @@ buildPythonPackage rec{
     pyyaml
   ];
 
+  pythonImportsCheck = [
+    "panflute"
+  ];
+
   meta = with lib; {
-    description = "A Pythonic alternative to John MacFarlane's pandocfilters, with extra helper functions";
+    description = "Pythonic alternative to John MacFarlane's pandocfilters, with extra helper functions";
     homepage = "http://scorreia.com/software/panflute";
     license = licenses.bsd3;
     maintainers = with maintainers; [ synthetica ];
