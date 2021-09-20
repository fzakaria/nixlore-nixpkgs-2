From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] ocamlPackages.gen: disable tests with OCaml < 4.08
Date: Mon, 20 Sep 2021 16:19:50 +0000
Message-ID: <138718.patch.9108083f784e@nixpkgs.nixlore.dev>
In-Reply-To: <138718@nixpkgs.nixlore.dev>
References: <138718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138718/commits/9108083f784e6e7cdfa6c73b28f56e93d51257c1
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gen/default.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/gen/default.nix b/pkgs/development/ocaml-modules/gen/default.nix
index 77fc0b63c55e..1c12f3ac5f87 100644
--- a/pkgs/development/ocaml-modules/gen/default.nix
+++ b/pkgs/development/ocaml-modules/gen/default.nix
@@ -1,9 +1,8 @@
 { stdenv, lib, fetchFromGitHub, ocaml, findlib, ocamlbuild, qtest, ounit }:
 
-let version = "0.5"; in
-
-stdenv.mkDerivation {
-  name = "ocaml${ocaml.version}-gen-${version}";
+stdenv.mkDerivation rec {
+  version = "0.5";
+  pname = "ocaml${ocaml.version}-gen";
 
   src = fetchFromGitHub {
     owner = "c-cube";
@@ -13,14 +12,12 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [ ocaml findlib ocamlbuild ];
-  buildInputs = [ qtest ounit ];
+  buildInputs = lib.optionals doCheck [ qtest ounit ];
   strictDeps = true;
 
-  configureFlags = [
-    "--enable-tests"
-  ];
+  configureFlags = lib.optional doCheck "--enable-tests";
 
-  doCheck = true;
+  doCheck = lib.versionAtLeast ocaml.version "4.08";
   checkTarget = "test";
 
   createFindlibDestdir = true;
@@ -29,6 +26,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/c-cube/gen";
     description = "Simple, efficient iterators for OCaml";
     license = lib.licenses.bsd3;
-    platforms = ocaml.meta.platforms or [];
+    inherit (ocaml.meta) platforms;
   };
 }
