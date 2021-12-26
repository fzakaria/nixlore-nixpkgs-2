From: "Rudi Grinberg" <me@rgrinberg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] odoc-parser: allow multiple versions
Date: Sun, 26 Dec 2021 08:03:55 +0000
Message-ID: <152199.patch.1962a82c92ad@nixpkgs.nixlore.dev>
In-Reply-To: <152199@nixpkgs.nixlore.dev>
References: <152199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152199/commits/1962a82c92ad12bffb59dcb4f9dec1d3744cb74f
X-GitHub-Login: rgrinberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allow both 0.9.0 and 1.0.0 to accommodate different version of
ocamlformat
---
 .../ocaml-modules/odoc-parser/default.nix        | 16 +++++++++++++---
 .../tools/ocaml/ocamlformat/generic.nix          |  4 ++--
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/odoc-parser/default.nix b/pkgs/development/ocaml-modules/odoc-parser/default.nix
index e2c2e4a44a37..7a2b5abd974b 100644
--- a/pkgs/development/ocaml-modules/odoc-parser/default.nix
+++ b/pkgs/development/ocaml-modules/odoc-parser/default.nix
@@ -1,14 +1,24 @@
-{ lib, fetchurl, buildDunePackage, astring, result }:
+{ lib, fetchurl, buildDunePackage, astring, result , version ? "1.0.0" }:
 
+let param = {
+  "1.0.0" = {
+    sha256 = "sha256-tqoI6nGp662bK+vE2h7aDXE882dObVfRBFnZNChueqE=";
+  };
+  "0.9.0" = {
+    sha256 = "sha256-3w2tG605v03mvmZsS2O5c71y66O3W+n3JjFxIbXwvXk=";
+  };
+}."${version}"; in
+
+let v = version; in
 buildDunePackage rec {
   pname = "odoc-parser";
-  version = "1.0.0";
+  inherit version;
 
   minimumOCamlVersion = "4.02";
 
   src = fetchurl {
     url = "https://github.com/ocaml-doc/odoc-parser/releases/download/${version}/odoc-parser-${version}.tbz";
-    sha256 = "sha256-tqoI6nGp662bK+vE2h7aDXE882dObVfRBFnZNChueqE=";
+    inherit (param) sha256;
   };
 
   useDune2 = true;
diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
index b49f1c1358a4..ed58edb9fef5 100644
--- a/pkgs/development/tools/ocaml/ocamlformat/generic.nix
+++ b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
@@ -61,7 +61,7 @@ buildDunePackage {
       menhirSdk
       ocaml-version
       ocp-indent
-      odoc-parser
+      (if version == "0.20.0" then odoc-parser.override { version = "0.9.0"; } else odoc-parser)
       re
       stdio
       uuseg
@@ -82,7 +82,7 @@ buildDunePackage {
       menhirSdk
       ocp-indent
       dune-build-info
-      odoc-parser
+      (odoc-parser.override { version = "0.9.0"; })
     ]
     else if lib.versionAtLeast version "0.18.0"
     then [
