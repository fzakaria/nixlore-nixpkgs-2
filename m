From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] ocamlPackages.cmdliner_1_1: init at 1.1.1
Date: Tue, 14 Jun 2022 22:30:34 +0000
Message-ID: <177690.patch.3d35c9ebec7a@nixpkgs.nixlore.dev>
In-Reply-To: <177690@nixpkgs.nixlore.dev>
References: <177690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177690/commits/3d35c9ebec7a629c36d30d7866448d41d54d2535
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the latest version of cmdliner. This release broke many packages and
have more constraining dependencies so the previous version cannot be
removed from nixpkgs for now.

The previous version is still available as ocamlPackages.cmdliner_1_0
and ocamlPackages.cmdliner points to it for now.

(cherry picked from commit 5a61d189974198bcf61b494f11aabb65a77cb03e)
---
 .../ocaml-modules/cmdliner/1_0.nix            | 33 +++++++++++++++++++
 .../ocaml-modules/cmdliner/1_1.nix            | 32 ++++++++++++++++++
 .../ocaml-modules/cmdliner/default.nix        | 33 -------------------
 pkgs/top-level/ocaml-packages.nix             |  8 ++++-
 4 files changed, 72 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/cmdliner/1_0.nix
 create mode 100644 pkgs/development/ocaml-modules/cmdliner/1_1.nix
 delete mode 100644 pkgs/development/ocaml-modules/cmdliner/default.nix

diff --git a/pkgs/development/ocaml-modules/cmdliner/1_0.nix b/pkgs/development/ocaml-modules/cmdliner/1_0.nix
new file mode 100644
index 000000000000..ed96b1b61553
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cmdliner/1_0.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchurl, ocaml, findlib, ocamlbuild, topkg, result }:
+
+assert (lib.versionAtLeast ocaml.version "4.03");
+
+stdenv.mkDerivation rec {
+  pname = "cmdliner";
+  version = "1.0.4";
+
+  src = fetchurl {
+    url = "https://erratique.ch/software/${pname}/releases/${pname}-${version}.tbz";
+    sha256 = "1h04q0zkasd0mw64ggh4y58lgzkhg6yhzy60lab8k8zq9ba96ajw";
+  };
+
+  nativeBuildInputs = [ ocaml ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+  installTargets = "install install-doc";
+  installFlags = [
+    "LIBDIR=$(out)/lib/ocaml/${ocaml.version}/site-lib/${pname}"
+    "DOCDIR=$(out)/share/doc/${pname}"
+  ];
+  postInstall = ''
+    mv $out/lib/ocaml/${ocaml.version}/site-lib/${pname}/{opam,${pname}.opam}
+  '';
+
+  meta = with lib; {
+    homepage = "https://erratique.ch/software/cmdliner";
+    description = "An OCaml module for the declarative definition of command line interfaces";
+    license = licenses.bsd3;
+    inherit (ocaml.meta) platforms;
+    maintainers = [ maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/cmdliner/1_1.nix b/pkgs/development/ocaml-modules/cmdliner/1_1.nix
new file mode 100644
index 000000000000..001d967fca1b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cmdliner/1_1.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchurl, ocaml, findlib, ocamlbuild, topkg, result }:
+
+stdenv.mkDerivation rec {
+  pname = "cmdliner";
+  version = "1.1.1";
+
+  src = fetchurl {
+    url = "https://erratique.ch/software/${pname}/releases/${pname}-${version}.tbz";
+    sha256 = "sha256-oa6Hw6eZQO+NHdWfdED3dtHckm4BmEbdMiAuRkYntfs=";
+  };
+
+  minimalOCamlVersion = "4.08";
+  nativeBuildInputs = [ ocaml ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+  installTargets = "install install-doc";
+  installFlags = [
+    "LIBDIR=$(out)/lib/ocaml/${ocaml.version}/site-lib/${pname}"
+    "DOCDIR=$(out)/share/doc/${pname}"
+  ];
+  postInstall = ''
+    mv $out/lib/ocaml/${ocaml.version}/site-lib/${pname}/{opam,${pname}.opam}
+  '';
+
+  meta = with lib; {
+    homepage = "https://erratique.ch/software/cmdliner";
+    description = "An OCaml module for the declarative definition of command line interfaces";
+    license = licenses.isc;
+    inherit (ocaml.meta) platforms;
+    maintainers = [ maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/cmdliner/default.nix b/pkgs/development/ocaml-modules/cmdliner/default.nix
deleted file mode 100644
index ed96b1b61553..000000000000
--- a/pkgs/development/ocaml-modules/cmdliner/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchurl, ocaml, findlib, ocamlbuild, topkg, result }:
-
-assert (lib.versionAtLeast ocaml.version "4.03");
-
-stdenv.mkDerivation rec {
-  pname = "cmdliner";
-  version = "1.0.4";
-
-  src = fetchurl {
-    url = "https://erratique.ch/software/${pname}/releases/${pname}-${version}.tbz";
-    sha256 = "1h04q0zkasd0mw64ggh4y58lgzkhg6yhzy60lab8k8zq9ba96ajw";
-  };
-
-  nativeBuildInputs = [ ocaml ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-  installTargets = "install install-doc";
-  installFlags = [
-    "LIBDIR=$(out)/lib/ocaml/${ocaml.version}/site-lib/${pname}"
-    "DOCDIR=$(out)/share/doc/${pname}"
-  ];
-  postInstall = ''
-    mv $out/lib/ocaml/${ocaml.version}/site-lib/${pname}/{opam,${pname}.opam}
-  '';
-
-  meta = with lib; {
-    homepage = "https://erratique.ch/software/cmdliner";
-    description = "An OCaml module for the declarative definition of command line interfaces";
-    license = licenses.bsd3;
-    inherit (ocaml.meta) platforms;
-    maintainers = [ maintainers.vbgl ];
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 406cfe25225d..afa2c06d9e2f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -177,7 +177,13 @@ let
 
     cil = callPackage ../development/ocaml-modules/cil { };
 
-    cmdliner = callPackage ../development/ocaml-modules/cmdliner { };
+    cmdliner_1_0 = callPackage ../development/ocaml-modules/cmdliner/1_0.nix { };
+
+    cmdliner_1_1 = callPackage ../development/ocaml-modules/cmdliner/1_1.nix { };
+
+    # The 1.1.0 release broke a lot of packages and is not compatible with
+    # OCaml < 4.08.
+    cmdliner = cmdliner_1_0;
 
     cohttp = callPackage ../development/ocaml-modules/cohttp { };
 
