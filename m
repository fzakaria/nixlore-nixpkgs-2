From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.pymanopt: add pre and post check
Date: Sun, 31 Jul 2022 12:13:07 +0000
Message-ID: <184208.patch.1142380b3f20@nixpkgs.nixlore.dev>
In-Reply-To: <184208@nixpkgs.nixlore.dev>
References: <184208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184208/commits/1142380b3f20ab82558f2e5a6279749906adbe8b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymanopt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
index 55d56b1f62d3..f04357596852 100644
--- a/pkgs/development/python-modules/pymanopt/default.nix
+++ b/pkgs/development/python-modules/pymanopt/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage rec {
   checkInputs = [ nose2 autograd matplotlib tensorflow ];
 
   checkPhase = ''
+    runHook preCheck
     # FIXME: Some numpy regression?
     # Traceback (most recent call last):
     #   File "/build/source/tests/manifolds/test_hyperbolic.py", line 270, in test_second_order_function_approximation
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     rm tests/manifolds/test_hyperbolic.py
 
     nose2 tests -v
+    runHook postCheck
   '';
 
   pythonImportsCheck = [ "pymanopt" ];
