From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build libxml2 in latest macos
Date: Wed, 24 Jun 2020 20:48:21 +0000
Message-ID: <91414.c649063272@nixpkgs.nixlore.dev>
In-Reply-To: <91414@nixpkgs.nixlore.dev>
References: <91414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91414#issuecomment-649063272
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I barely know what I'm doing.

I tried adding `lintl` as a build input to libxml2.

```patch
diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 7c39d803906..fb139e96fa4 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, fetchpatch
+{ stdenv, lib, fetchurl, fetchpatch, libintl
 , zlib, xz, python, ncurses, findXMLCatalogs
 , pythonSupport ? stdenv.buildPlatform == stdenv.hostPlatform
 , icuSupport ? false, icu ? null
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optional pythonSupport python
     ++ lib.optional (pythonSupport && python?isPy3 && python.isPy3) ncurses
+    ++ [ libintl ]
     # Libxml2 has an optional dependency on liblzma.  However, on impure
     # platforms, it may end up using that from /usr/lib, and thus lack a
     # RUNPATH for that, leading to undefined references for its users.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d88c63bcfb..b862b1b78eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13673,6 +13673,7 @@ in
 
   libxml2 = callPackage ../development/libraries/libxml2 {
     python = python3;
+    libintl = libintl;
   };
 
   libxml2Python = let
```

That got this error: 
```
output '/nix/store/7czx189wk20ss9yd1dw62s51r16fq83c-bootstrap-stage2-stdenv-darwin' is not allowed to refer to the following paths:
  /nix/store/f73jl5d5x4csv6n5p19643d35xly9hgm-gettext-0.20.1
  /nix/store/yqqpnmzvfmki829n705yw7b2x2vh3fyv-libiconv-osx-10.12.6
```
