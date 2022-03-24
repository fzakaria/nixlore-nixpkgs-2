From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/46] ocamlPackages.functoria: 3.1.1 -> 4.1.1
Date: Thu, 24 Mar 2022 17:37:13 +0000
Message-ID: <165661.patch.75ea005e19f5@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/75ea005e19f5efc35c5f00f8727b891b5d44da90
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/functoria/default.nix       | 24 ++++++++-----------
 .../ocaml-modules/functoria/runtime.nix       | 15 ++++++++----
 2 files changed, 20 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/ocaml-modules/functoria/default.nix b/pkgs/development/ocaml-modules/functoria/default.nix
index 4f1083203997..6c0978ee37be 100644
--- a/pkgs/development/ocaml-modules/functoria/default.nix
+++ b/pkgs/development/ocaml-modules/functoria/default.nix
@@ -1,29 +1,25 @@
-{ lib, fetchurl, buildDunePackage, alcotest, cmdliner
-, rresult, astring, fmt, ocamlgraph, logs, bos, fpath, ptime
+{ lib, buildDunePackage, alcotest, cmdliner
+, rresult, astring, fmt, logs, bos, fpath, ptime, emile
+, uri, functoria-runtime
 }:
 
-buildDunePackage rec {
+buildDunePackage {
   pname   = "functoria";
-  version = "3.1.1";
+  inherit (functoria-runtime) version src;
 
-  useDune2 = true;
+  duneVersion = "3";
 
-  minimumOCamlVersion = "4.04";
+  minimumOCamlVersion = "4.08";
 
-  src = fetchurl {
-    url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
-    sha256 = "0bihxbq16zwsi7frk4b8wz8993mvy2ym3n6288jhv0n0gb7c2f7m";
-  };
 
-  propagatedBuildInputs = [ cmdliner rresult astring fmt ocamlgraph logs bos fpath ptime ];
-  checkInputs = [ alcotest ];
+  propagatedBuildInputs = [ cmdliner rresult astring fmt logs bos fpath ptime uri emile ];
+  checkInputs = [ alcotest functoria-runtime ];
 
   doCheck = true;
 
   meta = with lib; {
     description = "A DSL to organize functor applications";
-    homepage    = "https://github.com/mirage/functoria";
-    license     = licenses.isc;
     maintainers = [ maintainers.vbgl ];
+    inherit (functoria-runtime.meta) homepage license;
   };
 }
diff --git a/pkgs/development/ocaml-modules/functoria/runtime.nix b/pkgs/development/ocaml-modules/functoria/runtime.nix
index 2ba13ce87389..d08561701331 100644
--- a/pkgs/development/ocaml-modules/functoria/runtime.nix
+++ b/pkgs/development/ocaml-modules/functoria/runtime.nix
@@ -1,17 +1,22 @@
-{ lib, buildDunePackage, functoria, cmdliner, fmt, alcotest }:
+{ lib, fetchurl, buildDunePackage, cmdliner, fmt, alcotest }:
 
-buildDunePackage {
+buildDunePackage rec {
   pname = "functoria-runtime";
+  version = "4.1.1";
 
-  inherit (functoria) version useDune2 src;
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage/releases/download/v${version}/mirage-${version}.tbz";
+    sha256 = "sha256-Os5Mj9MybpWg8rfrerB7HZ82433hsAZsrifTa0/FhxU=";
+  };
 
   propagatedBuildInputs = [ cmdliner fmt ];
-  checkInputs = [ alcotest functoria];
+  checkInputs = [ alcotest ];
   doCheck = true;
 
   meta = with lib; {
-    inherit (functoria.meta) homepage license;
     description = "Runtime support library for functoria-generated code";
+    homepage    = "https://github.com/mirage/mirage";
+    license     = licenses.isc;
     maintainers = [ maintainers.sternenseemann ];
   };
 }
