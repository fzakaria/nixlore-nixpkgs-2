From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.ppx_deriving: use version 5.0 for OCaml 4.04
Date: Fri, 01 Jan 2021 16:10:34 +0000
Message-ID: <108137.patch.0fcbd37ab120@nixpkgs.nixlore.dev>
In-Reply-To: <108137@nixpkgs.nixlore.dev>
References: <108137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108137/commits/0fcbd37ab12003c862a3a5900c70f565590e2fb1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_deriving/default.nix    | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_deriving/default.nix b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
index 643286fb5e2a..4337d66f8bdb 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
@@ -1,19 +1,31 @@
-{ lib, fetchzip, buildDunePackage
+{ lib, fetchzip, buildDunePackage, ocaml
 , cppo, ppx_derivers, ppxlib, ocaml-migrate-parsetree, result
 , ounit
 }:
 
+let
+  param =
+    if lib.versionAtLeast ocaml.version "4.05"
+    then {
+      version = "5.1";
+      sha256 = "0as0hy606vsbc4bf72vh2v23vdfaqlay22mlw6wbkr5b2l6w5b4w";
+    } else {
+      version = "5.0";
+      sha256 = "0ihw9d75ic82knv1cvc38fr0wki7vrkavaja362ra9cqbwr1y0al";
+    };
+in
+
 buildDunePackage rec {
   pname = "ppx_deriving";
-  version = "5.1";
+  inherit (param) version;
 
   useDune2 = true;
 
-  minimumOCamlVersion = "4.05";
+  minimumOCamlVersion = "4.04";
 
   src = fetchzip {
-    url = "https://github.com/ocaml-ppx/ppx_deriving/archive/v${version}.tar.gz";
-    sha256 = "0as0hy606vsbc4bf72vh2v23vdfaqlay22mlw6wbkr5b2l6w5b4w";
+    url = "https://github.com/ocaml-ppx/ppx_deriving/archive/v${param.version}.tar.gz";
+    inherit (param) sha256;
   };
 
   buildInputs = [ cppo ];
