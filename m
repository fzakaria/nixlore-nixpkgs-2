From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] reason: ppxlib migration
Date: Mon, 07 Jun 2021 13:09:20 +0000
Message-ID: <126066.patch.631146ca4bca@nixpkgs.nixlore.dev>
In-Reply-To: <126066@nixpkgs.nixlore.dev>
References: <126066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126066/commits/631146ca4bca00c340e915fa8d40574b00976b03
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrate from ocaml-migrate-parsetree to ppxlib fixing conflicts in downstream dependencies.
---
 pkgs/development/compilers/reason/default.nix | 17 +++++++-------
 .../compilers/reason/tests/hello/default.nix  | 23 +++++++++++++++++++
 .../compilers/reason/tests/hello/dune         |  4 ++++
 .../reason/tests/hello/helloreason.opam       |  0
 .../reason/tests/hello/helloreason.re         |  6 +++++
 5 files changed, 42 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/compilers/reason/tests/hello/default.nix
 create mode 100644 pkgs/development/compilers/reason/tests/hello/dune
 create mode 100644 pkgs/development/compilers/reason/tests/hello/helloreason.opam
 create mode 100644 pkgs/development/compilers/reason/tests/hello/helloreason.re

diff --git a/pkgs/development/compilers/reason/default.nix b/pkgs/development/compilers/reason/default.nix
index 35210aa426e8..b61af0c61cee 100644
--- a/pkgs/development/compilers/reason/default.nix
+++ b/pkgs/development/compilers/reason/default.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, makeWrapper, fetchFromGitHub, ocaml, findlib, dune_2
-, fix, menhir, menhirLib, menhirSdk, merlin-extend, ppx_tools_versioned, utop, cppo
+{ lib, callPackage, stdenv, makeWrapper, fetchFromGitHub, ocaml, findlib, dune_2
+, fix, menhir, menhirLib, menhirSdk, merlin-extend, ppxlib, utop, cppo, ppx_derivers
 }:
 
 stdenv.mkDerivation rec {
@@ -18,12 +18,6 @@ stdenv.mkDerivation rec {
     menhir
   ];
 
-  propagatedBuildInputs = [
-    menhirLib
-    merlin-extend
-    ppx_tools_versioned
-  ];
-
   buildInputs = [
     cppo
     dune_2
@@ -32,9 +26,16 @@ stdenv.mkDerivation rec {
     menhir
     menhirSdk
     ocaml
+    ppxlib
     utop
   ];
 
+  propagatedBuildInputs = [
+    menhirLib
+    merlin-extend
+    ppx_derivers
+  ];
+
   buildFlags = [ "build" ]; # do not "make tests" before reason lib is installed
 
   installPhase = ''
diff --git a/pkgs/development/compilers/reason/tests/hello/default.nix b/pkgs/development/compilers/reason/tests/hello/default.nix
new file mode 100644
index 000000000000..9b551a0a1ee5
--- /dev/null
+++ b/pkgs/development/compilers/reason/tests/hello/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildDunePackage, reason }:
+
+buildDunePackage rec {
+  pname = "helloreason";
+  version = "0.0.1";
+
+  src = ./.;
+
+  useDune2 = true;
+
+  buildInputs = [
+    reason
+  ];
+
+  doCheck = true;
+
+  doInstallCheck = true;
+  postInstallCheck = ''
+    $out/bin/${pname} | grep -q "Hello From Reason" > /dev/null
+  '';
+
+  meta.timeout = 60;
+}
diff --git a/pkgs/development/compilers/reason/tests/hello/dune b/pkgs/development/compilers/reason/tests/hello/dune
new file mode 100644
index 000000000000..578a56dc6de4
--- /dev/null
+++ b/pkgs/development/compilers/reason/tests/hello/dune
@@ -0,0 +1,4 @@
+(executable
+ (name helloreason)
+ (public_name helloreason)
+ (libraries reason))
diff --git a/pkgs/development/compilers/reason/tests/hello/helloreason.opam b/pkgs/development/compilers/reason/tests/hello/helloreason.opam
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/compilers/reason/tests/hello/helloreason.re b/pkgs/development/compilers/reason/tests/hello/helloreason.re
new file mode 100644
index 000000000000..795bd314dcfb
--- /dev/null
+++ b/pkgs/development/compilers/reason/tests/hello/helloreason.re
@@ -0,0 +1,6 @@
+let sayHello = () => {
+  let fromWhom = "From Reason";
+  print_endline("Hello " ++ fromWhom);
+};
+
+sayHello();
