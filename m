From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ligo: 0.36.0 -> 0.47.0
Date: Fri, 26 Aug 2022 12:00:30 +0000
Message-ID: <188389.patch.ae1e7e813ccf@nixpkgs.nixlore.dev>
In-Reply-To: <188389@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389/commits/ae1e7e813ccf2a611fe5d5ff3b2144b100683a7e
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.ringo: 0.5 → 0.9
ocamlPackages.data-encoding: 0.4.0 → 0.5.3
ocamlPackages.bls12-381: 1.1.0 -> 3.0.0
---
 pkgs/development/compilers/ligo/default.nix   | 16 +--
 pkgs/development/compilers/ligo/ligo.patch    | 99 +++++++++++--------
 .../ocaml-modules/bls12-381/default.nix       | 21 +++-
 .../ocaml-modules/bls12-381/unix.nix          | 34 -------
 .../ocaml-modules/data-encoding/default.nix   | 15 ++-
 .../ocaml-modules/ringo/default.nix           |  6 +-
 pkgs/development/ocaml-modules/ringo/lwt.nix  |  2 +-
 pkgs/top-level/ocaml-packages.nix             |  1 -
 8 files changed, 99 insertions(+), 95 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/bls12-381/unix.nix

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index 4629ebf1c46e..632737562f8c 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -3,27 +3,27 @@
 , git
 , coq
 , cacert
+, ocaml-crunch
 }:
 
 coq.ocamlPackages.buildDunePackage rec {
   pname = "ligo";
-  version = "0.36.0";
+  version = "0.47.0";
   src = fetchFromGitLab {
     owner = "ligolang";
     repo = "ligo";
     rev = version;
-    sha256 = "0zx8ai79ha3npm3aybzgisil27v9i052cqdllfri0fsc67dig78b";
+    sha256 = "sha256-VJs0pKA99mZXhipK1bSAZmgAHvYbGbjxdI2XyJYjSm0=";
     fetchSubmodules = true;
   };
 
   # The build picks this up for ligo --version
   LIGO_VERSION = version;
 
-  useDune2 = true;
-
   strictDeps = true;
 
   nativeBuildInputs = [
+    ocaml-crunch
     git
     coq
     coq.ocamlPackages.menhir
@@ -49,6 +49,11 @@ coq.ocamlPackages.buildDunePackage rec {
     core_unix
     pprint
     linenoise
+    dune-configurator
+    ctypes_stubs_js
+    crunch
+    zarith_stubs_js
+    pure-splitmix
 
     # Test helpers deps
     qcheck
@@ -61,7 +66,7 @@ coq.ocamlPackages.buildDunePackage rec {
     hacl-star-raw
     lwt-canceler
     ipaddr
-    bls12-381-unix
+    bls12-381
     bls12-381-legacy
     ptime
     mtime
@@ -93,6 +98,5 @@ coq.ocamlPackages.buildDunePackage rec {
     license = licenses.mit;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ ulrikstrid ];
-    broken = true; # at 2022-09-26; Must be updated to work with latest irmin
   };
 }
diff --git a/pkgs/development/compilers/ligo/ligo.patch b/pkgs/development/compilers/ligo/ligo.patch
index 1a076cf18cee..644e158318f7 100644
--- a/pkgs/development/compilers/ligo/ligo.patch
+++ b/pkgs/development/compilers/ligo/ligo.patch
@@ -1,23 +1,40 @@
+From 6926fed076c2f5aa3282dbca10538d156c045c6f Mon Sep 17 00:00:00 2001
+From: bezmuth <benkel97@protonmail.com>
+Date: Wed, 3 Aug 2022 15:53:10 +0100
+Subject: [PATCH] Compat with core v0.15.0
+
+---
+ ligo.opam                                  | 4 +++-
+ ligo.opam.locked                           | 5 +++--
+ src/bin/cli.ml                             | 4 ++--
+ src/bin/dune                               | 4 +++-
+ src/main/helpers/cli_helpers.ml            | 4 ++--
+ src/main/interpreter/dune                  | 2 +-
+ src/main/interpreter/interpreter.ml        | 2 ++
+ vendors/ligo-utils/simple-utils/dune       | 1 +
+ vendors/ligo-utils/simple-utils/snippet.ml | 2 +-
+ 9 files changed, 18 insertions(+), 10 deletions(-)
+
 diff --git a/ligo.opam b/ligo.opam
-index d561c74d1..3a8d34feb 100644
+index 47513217f..073f68ff5 100644
 --- a/ligo.opam
 +++ b/ligo.opam
 @@ -10,7 +10,9 @@ license: "MIT"
  # If you change the dependencies, run `opam lock` in the root
  depends: [
    # Jane Street Core
--  "core"
-+  "core" { >= "v0.14.0" & < "v0.16.0" }
-+  "core_kernel" { >= "v0.14.0" & "v0.16.0" }
-+  "core_unix" { >= "v0.14.0" & "v0.16.0" }
+-  "core" {= "v0.14.1"}
++  "core" {>= "v0.14.1" & < "v0.16.0"}
++  "core_kernel" { >= "v0.14.1" & "v0.16.0"}
++  "core_unix" { >= "v0.14.1"  & "v0.16.0"}
    # Tooling
    "odoc" { build }
    "ocamlfind" { build }
 diff --git a/ligo.opam.locked b/ligo.opam.locked
-index b4501cc76..c8ed8a41f 100644
+index fd6fccf03..458e11791 100644
 --- a/ligo.opam.locked
 +++ b/ligo.opam.locked
-@@ -50,8 +50,9 @@ depends: [
+@@ -47,8 +47,9 @@ depends: [
    "conf-rust" {= "0.1"}
    "conf-which" {= "1"}
    "coq" {= "8.13.2"}
@@ -28,12 +45,12 @@ index b4501cc76..c8ed8a41f 100644
 +  "core_unix" {= "v0.15.0"}
    "cppo" {= "1.6.8"}
    "csexp" {= "1.5.1"}
-   "cstruct" {= "6.0.1"}
+   "cstruct" {= "6.1.0"}
 diff --git a/src/bin/cli.ml b/src/bin/cli.ml
-index a6fc13e0d..ef5177868 100644
+index dcaa85621..e411d8f32 100644
 --- a/src/bin/cli.ml
 +++ b/src/bin/cli.ml
-@@ -12,7 +12,7 @@ let entry_point =
+@@ -14,7 +14,7 @@ let entry_point =
  let source_file =
      let name = "SOURCE_FILE" in
      let _doc = "the path to the smart contract file." in
@@ -42,7 +59,7 @@ index a6fc13e0d..ef5177868 100644
  
  let package_name =
    let name = "PACKAGE_NAME" in
-@@ -662,7 +662,7 @@ let main = Command.group ~preserve_subcommand_order:() ~summary:"the LigoLANG co
+@@ -783,7 +783,7 @@ let main = Command.group ~preserve_subcommand_order:() ~summary:"The LigoLANG co
    ]
  
  let run ?argv () =
@@ -51,27 +68,8 @@ index a6fc13e0d..ef5177868 100644
    (* Effect to error code *)
    match !return with
      Done -> 0;
-@@ -677,4 +677,3 @@ let run ?argv () =
-     match exn with
-     | Failure msg -> message msg
-     | exn -> message (Exn.to_string exn)
--  
-diff --git a/src/bin/cli_helpers.ml b/src/bin/cli_helpers.ml
-index b64a17d53..8c4c43dde 100644
---- a/src/bin/cli_helpers.ml
-+++ b/src/bin/cli_helpers.ml
-@@ -66,7 +66,7 @@ let run_command (cmd : command) =
-     (fun p -> Lwt.map  
-       (fun status -> 
-         match status with
--          Caml.Unix.WEXITED 0 -> Ok ()
-+          Caml_unix.WEXITED 0 -> Ok ()
-         | _ -> Error ("unknown error"))
-         p#status) in
-   Lwt_main.run status
-\ No newline at end of file
 diff --git a/src/bin/dune b/src/bin/dune
-index 295c056f3..08d980439 100644
+index 03e5f17b5..74340ae9d 100644
 --- a/src/bin/dune
 +++ b/src/bin/dune
 @@ -11,7 +11,9 @@
@@ -84,31 +82,47 @@ index 295c056f3..08d980439 100644
 +  core_unix.filename_unix)
   (modules cli version))
  
- (library
+ 
+diff --git a/src/main/helpers/cli_helpers.ml b/src/main/helpers/cli_helpers.ml
+index 3d09ee6b8..585cca6fa 100644
+--- a/src/main/helpers/cli_helpers.ml
++++ b/src/main/helpers/cli_helpers.ml
+@@ -71,7 +71,7 @@ let run_command (cmd : command) =
+     (fun p -> Lwt.map  
+       (fun status -> 
+         match status with
+-          Caml.Unix.WEXITED 0 -> Ok ()
++          Caml_unix.WEXITED 0 -> Ok ()
+         | _ -> Error ("unknown error"))
+         p#status) in
+-  Lwt_main.run status
+\ No newline at end of file
++  Lwt_main.run status
 diff --git a/src/main/interpreter/dune b/src/main/interpreter/dune
-index c55e24a88..f9762a297 100644
+index 6ccc74ff0..7d38bb822 100644
 --- a/src/main/interpreter/dune
 +++ b/src/main/interpreter/dune
 @@ -4,4 +4,4 @@
   (instrumentation
    (backend bisect_ppx))
-  (libraries tezos-011-PtHangz2-test-helpers ast_aggregated ligo_interpreter
--   main_errors ligo_compile build fuzz ligo_run self_ast_typed))
-+   main_errors ligo_compile build fuzz ligo_run self_ast_typed core_unix.sys_unix))
+  (libraries tezos-013-PtJakart-test-helpers ast_aggregated ligo_interpreter
+-   main_errors ligo_compile build fuzz ligo_run self_ast_typed bls12-381))
++   main_errors ligo_compile build fuzz ligo_run self_ast_typed bls12-381 core_unix.sys_unix))
 diff --git a/src/main/interpreter/interpreter.ml b/src/main/interpreter/interpreter.ml
-index b0379029c..530e08c3a 100644
+index 0f76a286c..d9a389a6b 100644
 --- a/src/main/interpreter/interpreter.ml
 +++ b/src/main/interpreter/interpreter.ml
-@@ -2,6 +2,7 @@ open Simple_utils.Trace
- open Simple_utils
+@@ -3,6 +3,8 @@ open Simple_utils
  open Ligo_interpreter.Types
  open Ligo_interpreter.Combinators
-+module Sys = Sys_unix
  
++module Sys = Sys_unix
++
  module AST = Ast_aggregated
  
+ include AST.Types
 diff --git a/vendors/ligo-utils/simple-utils/dune b/vendors/ligo-utils/simple-utils/dune
-index ca9f2bf5c..62c39087b 100644
+index becca2f86..a890dbf62 100644
 --- a/vendors/ligo-utils/simple-utils/dune
 +++ b/vendors/ligo-utils/simple-utils/dune
 @@ -6,6 +6,7 @@
@@ -132,3 +146,6 @@ index 658f115f2..f23000590 100644
    let start = l#start#line in
    let start_column = l#start#offset `Byte in
    let stop = l#stop#line in
+-- 
+2.36.1
+
diff --git a/pkgs/development/ocaml-modules/bls12-381/default.nix b/pkgs/development/ocaml-modules/bls12-381/default.nix
index 0568f8990320..a78132f9ba0b 100644
--- a/pkgs/development/ocaml-modules/bls12-381/default.nix
+++ b/pkgs/development/ocaml-modules/bls12-381/default.nix
@@ -1,14 +1,17 @@
-{ lib, buildDunePackage, fetchFromGitLab, ff-sig, zarith }:
+{ lib, buildDunePackage, fetchFromGitLab, ff-sig, zarith
+, zarith_stubs_js, integers_stubs_js, integers, hex
+, ff-pbt, bisect_ppx, alcotest
+}:
 
 buildDunePackage rec {
   pname = "bls12-381";
-  version = "1.1.0";
+  version = "3.0.0";
 
   src = fetchFromGitLab {
     owner = "dannywillems";
     repo = "ocaml-bls12-381";
-    rev = "22247018c0651ea62ae898c8ffcc388cc73f758f";
-    sha256 = "ku6Rc+/lwFDoHTZTxgkhiF+kLkagi7944ntcu9vXWgI=";
+    rev = "4bbc7818e9ccd025c5e32006f8a9de370739bc43";
+    sha256 = "/Rw0mQvTfHyPqosWFPv+1FoY5Dwuwv9mB8UYjjHxodE=";
   };
 
   useDune2 = true;
@@ -18,6 +21,16 @@ buildDunePackage rec {
   propagatedBuildInputs = [
     ff-sig
     zarith
+    zarith_stubs_js
+    integers_stubs_js
+    integers
+    hex
+  ];
+
+  checkInputs = [
+    ff-pbt
+    bisect_ppx
+    alcotest
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/bls12-381/unix.nix b/pkgs/development/ocaml-modules/bls12-381/unix.nix
deleted file mode 100644
index 3ac3bb5d99f2..000000000000
--- a/pkgs/development/ocaml-modules/bls12-381/unix.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, buildDunePackage
-, bls12-381
-, hex
-, integers
-, zarith
-, alcotest
-, bisect_ppx
-, ff-pbt
-}:
-
-buildDunePackage {
-  pname = "bls12-381-unix";
-
-  inherit (bls12-381) version src useDune2 doCheck;
-
-  propagatedBuildInputs = [
-    bls12-381
-    hex
-    integers
-    zarith
-  ];
-
-  checkInputs = [
-    alcotest
-    bisect_ppx
-    ff-pbt
-  ];
-
-  meta = {
-    description = "UNIX version of BLS12-381 primitives implementing the virtual package bls12-381";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/development/ocaml-modules/data-encoding/default.nix b/pkgs/development/ocaml-modules/data-encoding/default.nix
index f7036d38d388..7bd01ff83157 100644
--- a/pkgs/development/ocaml-modules/data-encoding/default.nix
+++ b/pkgs/development/ocaml-modules/data-encoding/default.nix
@@ -1,30 +1,36 @@
 { lib
 , fetchFromGitLab
 , buildDunePackage
+, ppx_hash
+, either
 , ezjsonm
 , zarith
+, zarith_stubs_js
 , hex
 , json-data-encoding
 , json-data-encoding-bson
 , alcotest
 , crowbar
+, ppx_expect
 }:
 
 buildDunePackage {
   pname = "data-encoding";
-  version = "0.4.0";
+  version = "0.5.3";
 
   src = fetchFromGitLab {
     owner = "nomadic-labs";
     repo = "data-encoding";
-    rev = "v0.4";
-    sha256 = "1f88l9azpfk730hps5v6zlg4yyyyhj1gl27qy3cbbkzjc82d2rhx";
+    rev = "v0.5.3";
+    sha256 = "sha256-HMNpjh5x7vU/kXQNRjJtOvShEENoNuxjNNPBJfm+Rhg=";
   };
-  useDune2 = true;
 
   propagatedBuildInputs = [
+    either
     ezjsonm
+    ppx_hash
     zarith
+    zarith_stubs_js
     hex
     json-data-encoding
     json-data-encoding-bson
@@ -33,6 +39,7 @@ buildDunePackage {
   checkInputs = [
     alcotest
     crowbar
+    ppx_expect
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/ringo/default.nix b/pkgs/development/ocaml-modules/ringo/default.nix
index 7bfd38b869da..87a64beaa50d 100644
--- a/pkgs/development/ocaml-modules/ringo/default.nix
+++ b/pkgs/development/ocaml-modules/ringo/default.nix
@@ -2,19 +2,17 @@
 
 buildDunePackage rec {
   pname = "ringo";
-  version = "0.5";
+  version = "0.9";
 
   src = fetchFromGitLab {
     owner = "nomadic-labs";
     repo = "ringo";
     rev = "v${version}";
-    sha256 = "1zwha0ycv3rm3qnw7nkg2m08ibx39yxnx5fan4lnn82b0pdasjag";
+    sha256 = "sha256-lPb+WrRsmtOow9BX9FW4HoILlsTuuMrVlK0XPcXWZ9U=";
   };
 
   minimalOCamlVersion = "4.05";
 
-  useDune2 = true;
-
   doCheck = true;
 
   # If we just run the test as is it will try to test ringo-lwt
diff --git a/pkgs/development/ocaml-modules/ringo/lwt.nix b/pkgs/development/ocaml-modules/ringo/lwt.nix
index be9f5bbf2b22..7fb8fb7054e1 100644
--- a/pkgs/development/ocaml-modules/ringo/lwt.nix
+++ b/pkgs/development/ocaml-modules/ringo/lwt.nix
@@ -2,7 +2,7 @@
 
 buildDunePackage {
   pname = "ringo-lwt";
-  inherit (ringo) version src doCheck useDune2;
+  inherit (ringo) version src doCheck;
 
   minimalOCamlVersion = "4.08";
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ab35954827b5..ca3223703079 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -92,7 +92,6 @@ let
 
     bls12-381 = callPackage ../development/ocaml-modules/bls12-381 { };
     bls12-381-gen = callPackage ../development/ocaml-modules/bls12-381/gen.nix { };
-    bls12-381-unix = callPackage ../development/ocaml-modules/bls12-381/unix.nix { };
     bls12-381-legacy = callPackage ../development/ocaml-modules/bls12-381/legacy.nix { };
 
     bos = callPackage ../development/ocaml-modules/bos { };
