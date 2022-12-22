From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python310Packages.quantiphy-eval: add changelog to meta
Date: Thu, 22 Dec 2022 01:06:16 +0000
Message-ID: <207188.patch.2118355ed050@nixpkgs.nixlore.dev>
In-Reply-To: <207188@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188/commits/2118355ed050f2323c83d378612cde33cc080dd8
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 .../python-modules/quantiphy-eval/default.nix        | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quantiphy-eval/default.nix b/pkgs/development/python-modules/quantiphy-eval/default.nix
index b89d85096eb1..58b504b3d74b 100644
--- a/pkgs/development/python-modules/quantiphy-eval/default.nix
+++ b/pkgs/development/python-modules/quantiphy-eval/default.nix
@@ -2,21 +2,24 @@
 , buildPythonPackage
 , fetchFromGitHub
 , inform
+, pythonOlder
 , sly
 }:
 
 buildPythonPackage rec {
   pname = "quantiphy-eval";
   version = "0.5";
+  format = "flit";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "KenKundert";
     repo = "quantiphy_eval";
     rev = "v${version}";
-    sha256 = "sha256-7VHcuINhe17lRNkHUnZkVOEtD6mVWk5gu0NbrLZwprg=";
+    hash = "sha256-7VHcuINhe17lRNkHUnZkVOEtD6mVWk5gu0NbrLZwprg=";
   };
 
-  format = "flit";
   propagatedBuildInputs = [
     inform
     sly
@@ -30,9 +33,14 @@ buildPythonPackage rec {
   # tests require quantiphy import
   doCheck = false;
 
+  pythonImportsCheck = [
+    "quantiphy_eval"
+  ];
+
   meta = with lib; {
     description = "QuantiPhy support for evals in-line";
     homepage = "https://github.com/KenKundert/quantiphy_eval/";
+    changelog = "https://github.com/KenKundert/quantiphy_eval/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ jpetrucciani ];
   };
