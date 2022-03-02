From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_deriving: fix build with ocaml 4.07
Date: Wed, 02 Mar 2022 22:37:31 +0000
Message-ID: <162421.c1057464086@nixpkgs.nixlore.dev>
In-Reply-To: <162421@nixpkgs.nixlore.dev>
References: <162421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162421#issuecomment-1057464086
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as I can see, the diff of the PR you bisected to on ppx_deriving is:
```diff
commit a13cdfe520d87db401dd000fbd67cad728162a60
Author: Ulrik Strid <ulrik.strid@outlook.com>
Date:   Tue Feb 22 10:59:04 2022 +0100

    ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
    
    To keep this for the future we also strictDeps where possible, including for janePackages, topkg, oasis and ocamlbuild.
    This makes some closures significantly smaller and makes cross compilation easier

diff --git a/pkgs/development/ocaml-modules/ppx_deriving/default.nix b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
index 5563e611346..090c8113ce4 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
@@ -5,7 +5,7 @@
 , ppxlib
 , ppx_derivers
 , result
-, ounit
+, ounit2
 , ocaml-migrate-parsetree
 , ocaml-migrate-parsetree-2
 }:
@@ -37,7 +37,11 @@ buildDunePackage rec {
     inherit (params) sha256;
   };
 
-  buildInputs = [ ppxlib cppo ];
+  # This currently fails with dune
+  strictDeps = false;
+
+  nativeBuildInputs = [ cppo ];
+  buildInputs = [ ppxlib ];
   propagatedBuildInputs = [
     (if params.useOMP2
     then ocaml-migrate-parsetree-2
@@ -47,7 +51,7 @@ buildDunePackage rec {
   ];
 
   doCheck = true;
-  checkInputs = [ ounit ];
+  checkInputs = [ ounit2 ];
 
   meta = with lib; {
     description = "deriving is a library simplifying type-driven code generation on OCaml >=4.02.";
```
so if depending on ounit was a mistake, it was the case before.
