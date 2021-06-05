From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
Date: Sat, 05 Jun 2021 23:16:01 +0000
Message-ID: <125867.patch.4bb816b74873@nixpkgs.nixlore.dev>
In-Reply-To: <125867@nixpkgs.nixlore.dev>
References: <125867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125867/commits/4bb816b7487313321fab49d39522db68e541399f
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocamlgraph/default.nix      | 37 ++++++-------------
 1 file changed, 12 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlgraph/default.nix b/pkgs/development/ocaml-modules/ocamlgraph/default.nix
index 5ae4f6ad3fa7..28fc055db74f 100644
--- a/pkgs/development/ocaml-modules/ocamlgraph/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlgraph/default.nix
@@ -1,39 +1,26 @@
-{ stdenv, lib, fetchurl, ocaml, findlib
+{ lib, fetchurl, buildDunePackage
 , gtkSupport ? true
-, lablgtk
+, lablgtk, stdlib-shims
 }:
 
-stdenv.mkDerivation rec {
+buildDunePackage rec {
   pname = "ocamlgraph";
-  version = "1.8.8";
+  version = "2.0.0";
 
   src = fetchurl {
-    url = "http://ocamlgraph.lri.fr/download/ocamlgraph-${version}.tar.gz";
-    sha256 = "0m9g16wrrr86gw4fz2fazrh8nkqms0n863w7ndcvrmyafgxvxsnr";
+    url = "https://github.com/backtracking/ocamlgraph/releases/download/${version}/ocamlgraph-${version}.tbz";
+    sha256 = "sha256-IP4md5feUyIIik37UjibLqBReHlSqKT27XD8tpdIJgk=";
   };
 
-  buildInputs = [ ocaml findlib ]
-  ++ lib.optional gtkSupport lablgtk
-  ;
+  useDune2 = true;
 
-  createFindlibDestdir = true;
+  buildInputs = [ stdlib-shims ] ++ lib.optional gtkSupport lablgtk;
 
-  buildFlags =  [ "all" ];
-  installTargets = [ "install-findlib" ];
-
-  postInstall = lib.optionalString gtkSupport ''
-    mkdir -p $out/bin
-    cp dgraph/dgraph.opt $out/bin/graph-viewer
-    cp editor/editor.opt $out/bin/graph-editor
-  '';
-
-  meta = {
+  meta = with lib; {
     homepage = "http://ocamlgraph.lri.fr/";
+    downloadPage = "https://github.com/backtracking/ocamlgraph";
     description = "Graph library for Objective Caml";
-    license = lib.licenses.gpl2Oss;
-    platforms = ocaml.meta.platforms or [];
-    maintainers = [
-      lib.maintainers.kkallio
-    ];
+    license = licenses.gpl2Oss;
+    maintainers = with maintainers; [ kkallio ];
   };
 }
