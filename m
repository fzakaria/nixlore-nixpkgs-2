From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Mon, 15 Mar 2021 12:08:35 +0000
Message-ID: <116367.rc594280085@nixpkgs.nixlore.dev>
In-Reply-To: <116367.rc593995439@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev> <116367.rc593995439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#discussion_r594280085
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -21,7 +21,7 @@ with pkgs;
>      , pythonOnTargetForTarget
>      , self # is pythonOnHostForTarget
>      }: let
> -      pythonPackages = callPackage
> +      pythonPackagesFan = callPackage

Okay, I think there's a cleaner solution for what you are trying to do. The following patch should apply on your branch:

```patch
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index fea5a992602..551697d2f05 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -21,7 +21,7 @@ with pkgs;
     , pythonOnTargetForTarget
     , self # is pythonOnHostForTarget
     }: let
-      pythonPackagesFan = callPackage
+      pythonPackages = callPackage
         ({ pkgs, stdenv, python, overrides }: let
           pythonPackagesFun = import ../../../top-level/python-packages.nix {
             inherit stdenv pkgs lib;
@@ -69,17 +69,17 @@ with pkgs;
               recursivePthLoader
             ;
           };
+          aliases = self: super: lib.optionalAttrs (config.allowAliases or true)
+            (import ../../../top-level/python-aliases.nix lib super);
         in lib.makeScopeWithSplicing
           pkgs.splicePackages
           pkgs.newScope
           otherSplices
           keep
-          (lib.extends overrides pythonPackagesFun))
+          (lib.extends (lib.composeExtensions aliases overrides) pythonPackagesFun))
         {
           overrides = packageOverrides;
         };
-        aliases = lib.optionalAttrs (config.allowAliases or true) (import ../../../top-level/python-aliases.nix lib pythonPackagesFan);
-        pythonPackages = pythonPackagesFan // aliases;
     in rec {
         isPy27 = pythonVersion == "2.7";
         isPy35 = pythonVersion == "3.5";
```

Side note: a `rec` set would definitely helped in now place here.
