From: "kangaroo" <kangaroo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: isl_0_20
Date: Thu, 20 Apr 2023 22:00:35 +0000
Message-ID: <226578.c1516995389@nixpkgs.nixlore.dev>
In-Reply-To: <226578@nixpkgs.nixlore.dev>
References: <226578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226578#issuecomment-1516995389
X-GitHub-Login: kangaroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing on riscv64 hardware with the following diff:

```
diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index 039d7138278..9c57204b90d 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -5,7 +5,7 @@
 , patches ? []
 }:

-{ lib, stdenv, fetchurl, gmp
+{ lib, stdenv, fetchurl, gmp, autoreconfHook
 }:

 stdenv.mkDerivation {
@@ -19,6 +19,7 @@ stdenv.mkDerivation {
   inherit patches;

   strictDeps = true;
+  nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ gmp ];

   inherit configureFlags;
```
