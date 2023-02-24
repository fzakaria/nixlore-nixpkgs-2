From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.kiwisolver: move NIX_CFLAGS_COMPILE out of env
Date: Fri, 24 Feb 2023 03:21:50 +0000
Message-ID: <217958.patch.e1fe0fe490bf@nixpkgs.nixlore.dev>
In-Reply-To: <217958@nixpkgs.nixlore.dev>
References: <217958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217958/commits/e1fe0fe490bf39bb12f7d84125a968eabfdfcbf8
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will be reapplied to staging because it causes rebuilds
---
 pkgs/development/python-modules/kiwisolver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kiwisolver/default.nix b/pkgs/development/python-modules/kiwisolver/default.nix
index ba35537a866b..1481bc8699c0 100644
--- a/pkgs/development/python-modules/kiwisolver/default.nix
+++ b/pkgs/development/python-modules/kiwisolver/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     hash = "sha256-1BmXUZ/LpKHkbrSi/jG8EvD/lXsrgbrCjbJHRPMz6VU=";
   };
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin [
+  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin [
     "-I${lib.getDev libcxx}/include/c++/v1"
   ];
 
