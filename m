From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wrapjulia: use buildFHSEnv instead of the alias buildFHSUserEnv
Date: Sat, 14 Jan 2023 11:30:43 +0000
Message-ID: <210685.patch.b7eb5d387c47@nixpkgs.nixlore.dev>
In-Reply-To: <210685@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685/commits/b7eb5d387c47327e9bfa317ffa30cc2b58285aba
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/with-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/with-packages.nix b/pkgs/development/compilers/julia/with-packages.nix
index 336ba9d0639c..9aea0b864631 100644
--- a/pkgs/development/compilers/julia/with-packages.nix
+++ b/pkgs/development/compilers/julia/with-packages.nix
@@ -1,4 +1,4 @@
-{ lib, buildFHSUserEnv, callPackage, julia, fetchurl }:
+{ lib, buildFHSEnv, callPackage, julia, fetchurl }:
 
 # The function `withPackages` can be used to create a Julia environment
 # with a specified set of packages as shown by the following example
@@ -25,7 +25,7 @@ let juliaPackages = lib.recurseIntoAttrs
         extraPackages = juliaPackages.computeRequiredJuliaPackages nixPackages;
       };
 
-    julia-env =  buildFHSUserEnv {
+    julia-env =  buildFHSEnv {
       name = "julia";
 
       targetPkgs = pkgs: (with pkgs; [ julia ]);
