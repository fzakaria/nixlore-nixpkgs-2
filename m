From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.jax: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:08 +0000
Message-ID: <257527.patch.b2bd21fd69fc@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/b2bd21fd69fc7d0eb6dc06bd5fc733c964a77a73
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index 4f8235bac578..debfe20a264e 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -115,7 +115,7 @@ buildPythonPackage rec {
     "tests/lax_test.py"
   ];
 
-  pythonImportsCheck = [ "jax" ];
+  pythonImportsExtrasCheck = [ "jax" ]; # requires jaxlib
 
   meta = with lib; {
     description = "Differentiate, compile, and transform Numpy code";
