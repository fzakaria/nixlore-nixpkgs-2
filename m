From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.numpyro: 0.11.0 -> 0.12.0
Date: Wed, 31 May 2023 23:45:35 +0000
Message-ID: <235296.patch.318798f195ef@nixpkgs.nixlore.dev>
In-Reply-To: <235296@nixpkgs.nixlore.dev>
References: <235296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235296/commits/318798f195ef984a4837b7cea5e1db5926928a58
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pyro-ppl/numpyro/releases/tag/0.12.0
---
 pkgs/development/python-modules/numpyro/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index beb8557d4a7c..1090bad9b744 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "numpyro";
-  version = "0.11.0";
+  version = "0.12.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit version pname;
-    hash = "sha256-01fdGgFZ+G1FwjNwitM6PT1TQx0FtLvs4dBorkFoqo4=";
+    hash = "sha256-TaNZ+k8bxo6l/A8W26ixEV4t1mrkQVrmYFVejDbHyKM=";
   };
 
   propagatedBuildInputs = [
@@ -60,6 +60,11 @@ buildPythonPackage rec {
     "test_model_transformation"
   ];
 
+  disabledTestPaths = [
+    # Missing dependency
+    "test/test_pickle.py"
+  ];
+
   meta = with lib; {
     description = "Library for probabilistic programming with NumPy";
     homepage = "https://num.pyro.ai/";
