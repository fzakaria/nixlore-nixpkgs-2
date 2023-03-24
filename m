From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beam-modules: don't reimplement callPackage
Date: Fri, 24 Mar 2023 20:55:29 +0000
Message-ID: <222950.patch.1db7e428bb59@nixpkgs.nixlore.dev>
In-Reply-To: <222950@nixpkgs.nixlore.dev>
References: <222950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222950/commits/1db7e428bb59f3baf7d88452a057c48e99929464
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/lib.nix | 35 +++++++++------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/beam-modules/lib.nix b/pkgs/development/beam-modules/lib.nix
index 2d93b28cda6b..f4eeeb59d562 100644
--- a/pkgs/development/beam-modules/lib.nix
+++ b/pkgs/development/beam-modules/lib.nix
@@ -1,19 +1,6 @@
-{ __splicedPackages, lib }:
+{ callPackageNoMkOverridable, makeOverridable }:
 
-let
-  pkgs = __splicedPackages;
-in
-rec {
-
-  /* Similar to callPackageWith/callPackage, but without makeOverridable
-  */
-  callPackageWith = autoArgs: fn: args:
-    let
-      f = if pkgs.lib.isFunction fn then fn else import fn;
-      auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
-    in f (auto // args);
-
-  callPackage = callPackageWith pkgs;
+{
 
   /* Uses generic-builder to evaluate provided drv containing OTP-version
   specific data.
@@ -31,10 +18,10 @@ rec {
   */
   callErlang = drv: args:
     let
-      builder = callPackage ../../development/interpreters/erlang/generic-builder.nix args;
+      builder = callPackageNoMkOverridable ../../development/interpreters/erlang/generic-builder.nix args;
     in
-      callPackage drv {
-        mkDerivation = pkgs.makeOverridable builder;
+      callPackageNoMkOverridable drv {
+        mkDerivation = makeOverridable builder;
       };
 
   /* Uses generic-builder to evaluate provided drv containing Elixir version
@@ -52,10 +39,10 @@ rec {
   */
   callElixir = drv: args:
     let
-      builder = callPackage ../interpreters/elixir/generic-builder.nix args;
+      builder = callPackageNoMkOverridable ../interpreters/elixir/generic-builder.nix args;
     in
-      callPackage drv {
-        mkDerivation = pkgs.makeOverridable builder;
+      callPackageNoMkOverridable drv {
+        mkDerivation = makeOverridable builder;
       };
 
   /* Uses generic-builder to evaluate provided drv containing Elixir version
@@ -73,10 +60,10 @@ rec {
   */
   callLFE = drv: args:
     let
-      builder = callPackage ../interpreters/lfe/generic-builder.nix args;
+      builder = callPackageNoMkOverridable ../interpreters/lfe/generic-builder.nix args;
     in
-      callPackage drv {
-        mkDerivation = pkgs.makeOverridable builder;
+      callPackageNoMkOverridable drv {
+        mkDerivation = makeOverridable builder;
       };
 
 }
