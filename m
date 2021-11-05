From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] OCaml: rename the minimumOCamlVersion consistent
Date: Fri, 05 Nov 2021 11:46:26 +0000
Message-ID: <144736.patch.63b34923bdc3@nixpkgs.nixlore.dev>
In-Reply-To: <144736@nixpkgs.nixlore.dev>
References: <144736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144736/commits/63b34923bdc37ad8fae303f3ecc172d4e7de7bfb
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/ocaml.section.md |  6 +++---
 pkgs/build-support/ocaml/default.nix      | 25 ++++++++++++++---------
 pkgs/build-support/ocaml/dune.nix         | 15 +++++++++-----
 pkgs/build-support/ocaml/oasis.nix        | 16 ++++++++-------
 4 files changed, 37 insertions(+), 25 deletions(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index 5ffc23173d6d..b547f9062be8 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -6,7 +6,7 @@ Given that most of the OCaml ecosystem is now built with dune, nixpkgs includes
 
 Here is a simple package example.
 
-- It defines an (optional) attribute `minimalOCamlVersion` that will be used to
+- It defines an (optional) attribute `minimumOcamlVersion` that will be used to
   throw a descriptive evaluation error if building with an older OCaml is
   attempted.
 
@@ -43,7 +43,7 @@ buildDunePackage rec {
   version = "0.15.0";
   useDune2 = true;
 
-  minimalOCamlVersion = "4.04";
+  minimumOcamlVersion = "4.04";
 
   src = fetchFromGitHub {
     owner  = "inhabitedtype";
@@ -76,7 +76,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.02";
+  minimumOcamlVersion = "4.02";
 
   src = fetchurl {
     url = "https://github.com/flowtype/ocaml-${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
diff --git a/pkgs/build-support/ocaml/default.nix b/pkgs/build-support/ocaml/default.nix
index cd17eb688c2e..a6f4ed34f2bf 100644
--- a/pkgs/build-support/ocaml/default.nix
+++ b/pkgs/build-support/ocaml/default.nix
@@ -1,20 +1,25 @@
 { lib, stdenv, writeText, ocaml, findlib, ocamlbuild, camlp4 }:
 
-{ name, version, nativeBuildInputs ? [],
-  createFindlibDestdir ?  true,
-  dontStrip ? true,
-  minimumSupportedOcamlVersion ? null,
-  hasSharedObjects ? false,
-  setupHook ? null,
-  meta ? {}, ...
+{ name
+, version
+, nativeBuildInputs ? [ ]
+, createFindlibDestdir ? true
+, dontStrip ? true
+, minimumOCamlVersion ? null
+, hasSharedObjects ? false
+, setupHook ? null
+, meta ? { }
+, ...
 }@args:
 let
   defaultMeta = {
-    platforms = ocaml.meta.platforms or [];
+    platforms = ocaml.meta.platforms or [ ];
   };
 in
-  assert minimumSupportedOcamlVersion != null ->
-          lib.versionOlder minimumSupportedOcamlVersion ocaml.version;
+
+if args ? minimumOCamlVersion && lib.versionOlder ocaml.version args.minimumOCamlVersion
+then throw "${name}-${version} is not available for OCaml ${ocaml.version}"
+else
 
 stdenv.mkDerivation (args // {
   name = "ocaml-${name}-${version}";
diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index 6bdec501630e..ed6c8bbda601 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -1,11 +1,16 @@
 { lib, stdenv, ocaml, findlib, dune_1, dune_2 }:
 
-{ pname, version, nativeBuildInputs ? [], enableParallelBuilding ? true, ... }@args:
+{ pname
+, version
+, nativeBuildInputs ? [ ]
+, enableParallelBuilding ? true
+, minimumOCamlVersion ? null
+, ...
+}@args:
 
 let Dune = if args.useDune2 or false then dune_2 else dune_1; in
 
-if (args ? minimumOCamlVersion && ! lib.versionAtLeast ocaml.version args.minimumOCamlVersion) ||
-   (args ? minimalOCamlVersion && ! lib.versionAtLeast ocaml.version args.minimalOCamlVersion)
+if args ? minimumOCamlVersion && lib.versionOlder ocaml.version args.minimumOCamlVersion
 then throw "${pname}-${version} is not available for OCaml ${ocaml.version}"
 else
 
@@ -13,7 +18,7 @@ stdenv.mkDerivation ({
 
   inherit enableParallelBuilding;
   dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
+  configurePlatforms = [ ];
 
   buildPhase = ''
     runHook preBuild
@@ -37,6 +42,6 @@ stdenv.mkDerivation ({
 
   nativeBuildInputs = [ ocaml Dune findlib ] ++ nativeBuildInputs;
 
-  meta = (args.meta or {}) // { platforms = args.meta.platforms or ocaml.meta.platforms; };
+  meta = (args.meta or { }) // { platforms = args.meta.platforms or ocaml.meta.platforms; };
 
 })
diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
index ee231a6e258c..21bfc172ec51 100644
--- a/pkgs/build-support/ocaml/oasis.nix
+++ b/pkgs/build-support/ocaml/oasis.nix
@@ -1,14 +1,16 @@
 { lib, stdenv, ocaml_oasis, ocaml, findlib, ocamlbuild }:
 
-{ pname, version, buildInputs ? [], meta ? { platforms = ocaml.meta.platforms or []; },
-  minimumOCamlVersion ? null,
-  createFindlibDestdir ? true,
-  dontStrip ? true,
-  ...
+{ pname
+, version
+, buildInputs ? [ ]
+, meta ? { platforms = ocaml.meta.platforms or [ ]; }
+, minimumOCamlVersion ? null
+, createFindlibDestdir ? true
+, dontStrip ? true
+, ...
 }@args:
 
-if args ? minimumOCamlVersion &&
-   ! lib.versionAtLeast ocaml.version args.minimumOCamlVersion
+if args ? minimumOCamlVersion && lib.versionOlder ocaml.version args.minimumOCamlVersion
 then throw "${pname}-${version} is not available for OCaml ${ocaml.version}"
 else
 
