From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.augmax: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:18 +0000
Message-ID: <257527.patch.cabb4ff466c0@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/cabb4ff466c0c6fec871c9351cdaa4cf46f07f10
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/augmax/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/augmax/default.nix b/pkgs/development/python-modules/augmax/default.nix
index 48eb38cad3d2..2b22a8b03f77 100644
--- a/pkgs/development/python-modules/augmax/default.nix
+++ b/pkgs/development/python-modules/augmax/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   # jaxlib is necessary for the pythonImportsCheckPhase.
   nativeCheckInputs = [ jaxlib ];
 
-  pythonImportsCheck = [ "augmax" ];
+  pythonImportsExtrasCheck = [ "augmax" ];
 
   meta = with lib; {
     description = "Efficiently Composable Data Augmentation on the GPU with Jax";
