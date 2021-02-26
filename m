From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.dune: rename into dune_1
Date: Fri, 26 Feb 2021 16:40:04 +0000
Message-ID: <114478.patch.1ea5adfd0aaf@nixpkgs.nixlore.dev>
In-Reply-To: <114478@nixpkgs.nixlore.dev>
References: <114478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114478/commits/1ea5adfd0aafec69d4a2909773669077cdb71399
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/ocaml/dune.nix             |  4 +--
 pkgs/development/tools/ocaml/dune/1.nix       | 32 +++++++++++++++++++
 pkgs/development/tools/ocaml/dune/default.nix | 32 -------------------
 pkgs/top-level/aliases.nix                    |  2 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/ocaml-packages.nix             |  2 +-
 6 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/tools/ocaml/dune/1.nix
 delete mode 100644 pkgs/development/tools/ocaml/dune/default.nix

diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index f9f59b21510f..56fe8a60484e 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, ocaml, findlib, dune, dune_2 }:
+{ lib, stdenv, ocaml, findlib, dune_1, dune_2 }:
 
 { pname, version, buildInputs ? [], enableParallelBuilding ? true, ... }@args:
 
-let Dune = if args.useDune2 or false then dune_2 else dune; in
+let Dune = if args.useDune2 or false then dune_2 else dune_1; in
 
 if args ? minimumOCamlVersion &&
    ! lib.versionAtLeast ocaml.version args.minimumOCamlVersion
diff --git a/pkgs/development/tools/ocaml/dune/1.nix b/pkgs/development/tools/ocaml/dune/1.nix
new file mode 100644
index 000000000000..bbdbc45270d0
--- /dev/null
+++ b/pkgs/development/tools/ocaml/dune/1.nix
@@ -0,0 +1,32 @@
+{ stdenv, lib, fetchurl, ocaml, findlib }:
+
+if !lib.versionAtLeast ocaml.version "4.02"
+then throw "dune is not available for OCaml ${ocaml.version}"
+else
+
+stdenv.mkDerivation rec {
+  pname = "dune";
+  version = "1.11.4";
+  src = fetchurl {
+    url = "https://github.com/ocaml/dune/releases/download/${version}/dune-build-info-${version}.tbz";
+    sha256 = "1rkc8lqw30ifjaz8d81la6i8j05ffd0whpxqsbg6dci16945zjvp";
+  };
+
+  buildInputs = [ ocaml findlib ];
+
+  buildFlags = [ "release" ];
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "LIBDIR=$(OCAMLFIND_DESTDIR)"
+  ];
+
+  dontAddPrefix = true;
+
+  meta = with lib; {
+    homepage = "https://dune.build/";
+    description = "A composable build system";
+    maintainers = [ maintainers.vbgl maintainers.marsam ];
+    license = licenses.mit;
+    inherit (ocaml.meta) platforms;
+  };
+}
diff --git a/pkgs/development/tools/ocaml/dune/default.nix b/pkgs/development/tools/ocaml/dune/default.nix
deleted file mode 100644
index bbdbc45270d0..000000000000
--- a/pkgs/development/tools/ocaml/dune/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, lib, fetchurl, ocaml, findlib }:
-
-if !lib.versionAtLeast ocaml.version "4.02"
-then throw "dune is not available for OCaml ${ocaml.version}"
-else
-
-stdenv.mkDerivation rec {
-  pname = "dune";
-  version = "1.11.4";
-  src = fetchurl {
-    url = "https://github.com/ocaml/dune/releases/download/${version}/dune-build-info-${version}.tbz";
-    sha256 = "1rkc8lqw30ifjaz8d81la6i8j05ffd0whpxqsbg6dci16945zjvp";
-  };
-
-  buildInputs = [ ocaml findlib ];
-
-  buildFlags = [ "release" ];
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "LIBDIR=$(OCAMLFIND_DESTDIR)"
-  ];
-
-  dontAddPrefix = true;
-
-  meta = with lib; {
-    homepage = "https://dune.build/";
-    description = "A composable build system";
-    maintainers = [ maintainers.vbgl maintainers.marsam ];
-    license = licenses.mit;
-    inherit (ocaml.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 812f5cf49b44..64f4b90881d5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -292,7 +292,7 @@ mapAliases ({
   i-score = throw "i-score has been removed: abandoned upstream."; # added 2020-11-21
   jamomacore = throw "jamomacore has been removed: abandoned upstream."; # added 2020-11-21
   jasper = throw "jasper has been removed: abandoned upstream with many vulnerabilities";
-  jbuilder = dune; # added 2018-09-09
+  jbuilder = dune_1; # added 2018-09-09
   jikes = throw "jikes was deprecated on 2019-10-07: abandoned by upstream";
   joseki = apache-jena-fuseki; # added 2016-02-28
   json_glib = json-glib; # added 2018-02-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 913be0fd257b..fcdc4c019b56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2212,7 +2212,7 @@ in
 
   duf = callPackage ../tools/misc/duf { };
 
-  inherit (ocamlPackages) dune dune_2 dune-release;
+  inherit (ocamlPackages) dune_1 dune_2 dune-release;
 
   duperemove = callPackage ../tools/filesystems/duperemove { };
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0b2c548c1e03..6c8de799f305 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -274,7 +274,7 @@ let
 
     dum = callPackage ../development/ocaml-modules/dum { };
 
-    dune = callPackage ../development/tools/ocaml/dune { };
+    dune_1 = callPackage ../development/tools/ocaml/dune/1.nix { };
 
     dune_2 =
       if lib.versionAtLeast ocaml.version "4.08"
