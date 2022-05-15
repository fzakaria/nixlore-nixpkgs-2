From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.seaborn: skip overly-strict-precision tests on non-x86
Date: Sun, 15 May 2022 00:12:35 +0000
Message-ID: <173073.patch.9660c200eed3@nixpkgs.nixlore.dev>
In-Reply-To: <173073@nixpkgs.nixlore.dev>
References: <173073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173073/commits/9660c200eed341792ff9888927085d1a5ede8673
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/seaborn/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/seaborn/default.nix b/pkgs/development/python-modules/seaborn/default.nix
index c190093bb30f..8d94264721b7 100644
--- a/pkgs/development/python-modules/seaborn/default.nix
+++ b/pkgs/development/python-modules/seaborn/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , matplotlib
@@ -33,16 +34,19 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # Tests fail because of AttributeError:...
+    # incompatible with matplotlib 3.5
     "TestKDEPlotBivariate"
     "TestBoxPlotter"
     "TestCatPlot"
     "TestKDEPlotUnivariate"
     "test_with_rug"
     "test_bivariate_kde_norm"
+  ] ++ lib.optionals (!stdenv.hostPlatform.isx86) [
+    # overly strict float tolerances
+    "TestDendrogram"
   ];
 
-  pythonImportsCheck= [
+  pythonImportsCheck = [
     "seaborn"
   ];
 
