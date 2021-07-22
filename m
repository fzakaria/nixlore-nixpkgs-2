From: "Jason R. McNeil" <jason@mcneil.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: Use default llvm
Date: Thu, 22 Jul 2021 07:02:59 +0000
Message-ID: <131033.patch.f863703dd296@nixpkgs.nixlore.dev>
In-Reply-To: <131033@nixpkgs.nixlore.dev>
References: <131033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131033/commits/f863703dd296665ab9a653910bc2be8524c020c6
X-GitHub-Login: jasonrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

compiler-rt versions 5-10 were marked as broken on aarch64-darwin
in #127979, preventing PHP from building.

Original rationale from c72c6a48ca2c for llvm 6.x is that 7.x wasn't
working for all packages, php being one, so it was locked to 6.x
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed1329180b20..159b85d8db4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12568,14 +12568,14 @@ in
 
   # Import PHP80 interpreter, extensions and packages
   php80 = callPackage ../development/interpreters/php/8.0.nix {
-    stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
+    stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
   };
   php80Extensions = recurseIntoAttrs php80.extensions;
   php80Packages = recurseIntoAttrs php80.packages;
 
   # Import PHP74 interpreter, extensions and packages
   php74 = callPackage ../development/interpreters/php/7.4.nix {
-    stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
+    stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
   };
   php74Extensions = recurseIntoAttrs php74.extensions;
   php74Packages = recurseIntoAttrs php74.packages;
