From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python310Packages.quantiphy-eval: disable pythonImportsCheck
Date: Thu, 22 Dec 2022 01:06:19 +0000
Message-ID: <207188.patch.0b2353bad6ae@nixpkgs.nixlore.dev>
In-Reply-To: <207188@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188/commits/0b2353bad6aeafeffb3a050cfa18b359ef9855f6
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quantiphy-eval/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/quantiphy-eval/default.nix b/pkgs/development/python-modules/quantiphy-eval/default.nix
index 58b504b3d74b..e86f9ebb5e95 100644
--- a/pkgs/development/python-modules/quantiphy-eval/default.nix
+++ b/pkgs/development/python-modules/quantiphy-eval/default.nix
@@ -33,9 +33,10 @@ buildPythonPackage rec {
   # tests require quantiphy import
   doCheck = false;
 
-  pythonImportsCheck = [
-    "quantiphy_eval"
-  ];
+  # Also affeted by the circular dependency on quantiphy
+  # pythonImportsCheck = [
+  #   "quantiphy_eval"
+  # ];
 
   meta = with lib; {
     description = "QuantiPhy support for evals in-line";
