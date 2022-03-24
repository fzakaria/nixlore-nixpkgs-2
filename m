From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/46] ocamlPackages.bls12-381: 1.1.0 -> 3.0.1
Date: Thu, 24 Mar 2022 17:36:57 +0000
Message-ID: <165661.patch.89af76699ce3@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/89af76699ce325b61baa89cd6eeed31ff2378c3e
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/bls12-381/default.nix       | 21 +++++++++---
 .../ocaml-modules/bls12-381/unix.nix          | 34 -------------------
 pkgs/top-level/ocaml-packages.nix             |  1 -
 3 files changed, 16 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/bls12-381/unix.nix

diff --git a/pkgs/development/ocaml-modules/bls12-381/default.nix b/pkgs/development/ocaml-modules/bls12-381/default.nix
index 0568f8990320..06e3191a90c4 100644
--- a/pkgs/development/ocaml-modules/bls12-381/default.nix
+++ b/pkgs/development/ocaml-modules/bls12-381/default.nix
@@ -1,23 +1,34 @@
-{ lib, buildDunePackage, fetchFromGitLab, ff-sig, zarith }:
+{ lib, buildDunePackage, fetchFromGitLab, ff-sig, ff-pbt, zarith
+, zarith_stubs_js, integers, integers_stubs_js, hex, alcotest }:
 
 buildDunePackage rec {
   pname = "bls12-381";
-  version = "1.1.0";
+  version = "3.0.1";
 
   src = fetchFromGitLab {
     owner = "dannywillems";
     repo = "ocaml-bls12-381";
     rev = "22247018c0651ea62ae898c8ffcc388cc73f758f";
-    sha256 = "ku6Rc+/lwFDoHTZTxgkhiF+kLkagi7944ntcu9vXWgI=";
+    sha256 = "sha256-ScKEkv+a83XJgcK9xiUqVQECoGT3PPx9stzz9QReu5I=";
   };
 
-  useDune2 = true;
+  strictDeps = true;
 
   minimalOCamlVersion = "4.08";
 
-  propagatedBuildInputs = [
+  buildInputs = [
     ff-sig
+    hex
+    integers
+    integers_stubs_js
     zarith
+    zarith_stubs_js
+  ]
+  ++ checkInputs; # dune builds tests at build-time
+
+  checkInputs = [
+    alcotest
+    ff-pbt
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
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 009596a08a4e..859e01e12c00 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -90,7 +90,6 @@ let
 
     bls12-381 = callPackage ../development/ocaml-modules/bls12-381 { };
     bls12-381-gen = callPackage ../development/ocaml-modules/bls12-381/gen.nix { };
-    bls12-381-unix = callPackage ../development/ocaml-modules/bls12-381/unix.nix { };
     bls12-381-legacy = callPackage ../development/ocaml-modules/bls12-381/legacy.nix { };
 
     bos = callPackage ../development/ocaml-modules/bos { };
