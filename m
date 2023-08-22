From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] gcc: default.nix: parameterize by version
Date: Tue, 22 Aug 2023 15:00:09 +0000
Message-ID: <250778.patch.59daa069474f@nixpkgs.nixlore.dev>
In-Reply-To: <250778@nixpkgs.nixlore.dev>
References: <250778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250778/commits/59daa069474fa5025762eafb86f5fa5bd1a89997
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 01cedef86b8bf..4be1d1a95f8df 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -31,8 +31,12 @@
 , disableGdbPlugin ? !enablePlugin
 , nukeReferences
 , callPackage
+, version
 }:
 
+# only gcc13 is currently supported
+assert lib.versions.major version == "13";
+
 # Make sure we get GNU sed.
 assert stdenv.buildPlatform.isDarwin -> gnused != null;
 
@@ -54,8 +58,8 @@ assert reproducibleBuild -> profiledCompiler == false;
 with lib;
 with builtins;
 
-let majorVersion = "13";
-    version = "${majorVersion}.1.0";
+let majorVersion = lib.versions.major version;
+    inherit version;
     disableBootstrap = !stdenv.hostPlatform.isDarwin && !profiledCompiler;
 
     inherit (stdenv) buildPlatform hostPlatform targetPlatform;
@@ -141,7 +145,7 @@ let majorVersion = "13";
         stageNameAddon
         crossNameAddon
       ;
-      # inherit generated with 'nix eval --json --impure --expr "with import ./. {}; lib.attrNames (lib.functionArgs gcc13.cc.override)" | jq '.[]' --raw-output'
+      # inherit generated with 'nix eval --json --impure --expr "with import ./. {}; lib.attrNames (lib.functionArgs gcc${majorVersion}.cc.override)" | jq '.[]' --raw-output'
       inherit
         binutils
         buildPackages
