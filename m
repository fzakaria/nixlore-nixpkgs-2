From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Mon, 16 Jan 2023 03:15:52 +0000
Message-ID: <204303.c1383416657@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1383416657
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be just because I don't know what I'm doing, but do we really need more than this to change the `with pkgs;` at the top of all-packages.nix to `with pkgs.__splicedPackages;`?

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb5f941b0a2..28786dc713f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8,7 +8,7 @@
 { lib, noSysDirs, config, overlays }:
 res: pkgs: super:
 
-with pkgs;
+with pkgs.__splicedPackages;
 
 {
   # A module system style type tag
@@ -14205,6 +14205,7 @@ with pkgs;
   # The GCC used to build libc for the target platform. Normal gccs will be
   # built with, and use, that cross-compiled libc.
   gccCrossStageStatic = assert stdenv.targetPlatform != stdenv.hostPlatform; let
+    binutilsNoLibc = pkgsHostTarget.binutilsNoLibc;
     libcCross1 = binutilsNoLibc.libc;
     in wrapCCWith {
       cc = gccFun {
```

A handful of tests for standard and cross attrs indicate it evaluates to the same store paths as before, including for those with the problematic dependency paths (like `nix` which uses `pkgsStatic.busybox`). Running nixpkgs-review also successfully evals the whole set and reports no changed packages

That said, I would still like to have `callPackageWithExtraSet` like @Artturin offered regardless of this
