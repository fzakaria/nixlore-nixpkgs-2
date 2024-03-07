From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Thu, 07 Mar 2024 00:49:11 +0000
Message-ID: <254801.c1982137701@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1982137701
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if truly related, but I have an issue adding an override to the packages in this PR:
```patch
diff --git pkgs/os-specific/bsd/freebsd/sys.nix pkgs/os-specific/bsd/freebsd/sys.nix
index fc42e2f0f1b6..74f1ee276d03 100644
--- pkgs/os-specific/bsd/freebsd/sys.nix
+++ pkgs/os-specific/bsd/freebsd/sys.nix
@@ -1,7 +1,6 @@
-{mkDerivation, buildPackages, buildFreebsd, hostArchBsd, patchesRoot, ... }:
-mkDerivation (let
-    cfg = "GENERIC";
-  in rec {
+{mkDerivation, buildPackages, buildFreebsd, hostArchBsd, patchesRoot, cfg ? "GENERIC", ... }:
+if cfg == "GENERIC" then throw "override did not work" else
+  mkDerivation (rec {
     path = "sys";
     extraPaths = ["include"];
```
With the throw in place I cannot evaluate `freebsd.sys.override { cfg = "FIRECRACKER"; }`.

My first guess was this additional `makeOverridable` but removing it does not change anything:
```patch
diff --git pkgs/os-specific/bsd/freebsd/make-derivation.nix pkgs/os-specific/bsd/freebsd/make-derivation.nix
index 7a2b4fe3d966..913b8440d3a4 100644
--- pkgs/os-specific/bsd/freebsd/make-derivation.nix
+++ pkgs/os-specific/bsd/freebsd/make-derivation.nix
@@ -1,5 +1,5 @@
 { lib, crossLibcStdenv, stdenv, hostVersion, buildPackages, buildFreebsd, hostArchBsd, compatIfNeeded, filterSource, ... }:
-lib.makeOverridable (attrs: let
+attrs: let
   # the use of crossLibcStdenv in the isStatic case is kind of a misnomer but I think it works
   stdenv' = if (attrs.isStatic or false) then crossLibcStdenv else stdenv;
 in stdenv'.mkDerivation (rec {
@@ -57,4 +57,4 @@ in stdenv'.mkDerivation (rec {
   preBuild = ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T_DECLARED -D_SIZE_T -Dsize_t=__SIZE_TYPE__ -D_WCHAR_T"
   '' + (attrs.preBuild or "");
-}))
+})
```
