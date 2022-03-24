From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/46] ocamlPackages.mirage-xen: 6.0.0 -> 7.0.0
Date: Thu, 24 Mar 2022 17:37:34 +0000
Message-ID: <165661.patch.bbe40bf6958d@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/bbe40bf6958d0ef4d109eadf1a0242e423802201
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-xen/default.nix      | 25 +++----------------
 .../mirage-xen/makefile-no-opam.patch         | 12 ---------
 .../ocaml-modules/mirage-xen/pkg-config.patch | 13 ----------
 3 files changed, 3 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/mirage-xen/makefile-no-opam.patch
 delete mode 100644 pkgs/development/ocaml-modules/mirage-xen/pkg-config.patch

diff --git a/pkgs/development/ocaml-modules/mirage-xen/default.nix b/pkgs/development/ocaml-modules/mirage-xen/default.nix
index 0d53d0f9c3b7..fb2781f862c4 100644
--- a/pkgs/development/ocaml-modules/mirage-xen/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-xen/default.nix
@@ -19,27 +19,15 @@
 
 buildDunePackage rec {
   pname = "mirage-xen";
-  version = "6.0.0";
+  version = "7.0.0";
 
   useDune2 = true;
 
   src = fetchurl {
-    url = "https://github.com/mirage/mirage-xen/releases/download/v${version}/mirage-xen-v${version}.tbz";
-    sha256 = "f991e972059b27993c287ad010d9281fee061efaa1dd475d0955179f93710fbd";
+    url = "https://github.com/mirage/mirage-xen/releases/download/v${version}/mirage-xen-${version}.tbz";
+    sha256 = "sha256-zNEZSVM7e7y+XzXozdGJBx6aRi1M/E7kbMeJGzL2iI8=";
   };
 
-  patches = [
-    ./makefile-no-opam.patch
-    ./pkg-config.patch
-  ];
-
-  # can't handle OCAMLFIND_DESTDIR with substituteAll
-  postPatch = ''
-    substituteInPlace lib/bindings/mirage-xen.pc \
-      --replace "@out@" "$out" \
-      --replace "@OCAMLFIND_DESTDIR@" "$OCAMLFIND_DESTDIR"
-  '';
-
   minimumOCamlVersion = "4.08";
 
   nativeBuildInputs = [
@@ -62,13 +50,6 @@ buildDunePackage rec {
     (ocaml-freestanding.override { target = "xen"; })
   ];
 
-  # Move pkg-config files into their well-known location.
-  # This saves us an extra setup hook and causes no issues
-  # since we patch all relative paths out of the .pc file.
-  postInstall = ''
-    mv $OCAMLFIND_DESTDIR/pkgconfig $out/lib/pkgconfig
-  '';
-
   meta = with lib; {
     description = "Xen core platform libraries for MirageOS";
     license = licenses.isc;
diff --git a/pkgs/development/ocaml-modules/mirage-xen/makefile-no-opam.patch b/pkgs/development/ocaml-modules/mirage-xen/makefile-no-opam.patch
deleted file mode 100644
index 905e6efc3f4a..000000000000
--- a/pkgs/development/ocaml-modules/mirage-xen/makefile-no-opam.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/lib/bindings/Makefile b/lib/bindings/Makefile
-index 4e413c0..67c7bdc 100644
---- a/lib/bindings/Makefile
-+++ b/lib/bindings/Makefile
-@@ -1,4 +1,6 @@
--PKG_CONFIG_PATH := $(shell opam config var prefix)/lib/pkgconfig
-+ifneq (, $(shell command -v opam))
-+	PKG_CONFIG_PATH ?= $(shell opam config var prefix)/lib/pkgconfig
-+endif
- 
- CC ?= cc
- FREESTANDING_CFLAGS := $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) pkg-config --cflags ocaml-freestanding)
diff --git a/pkgs/development/ocaml-modules/mirage-xen/pkg-config.patch b/pkgs/development/ocaml-modules/mirage-xen/pkg-config.patch
deleted file mode 100644
index 19205cf7ee4d..000000000000
--- a/pkgs/development/ocaml-modules/mirage-xen/pkg-config.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/lib/bindings/mirage-xen.pc b/lib/bindings/mirage-xen.pc
-index a03a217..8499aa4 100644
---- a/lib/bindings/mirage-xen.pc
-+++ b/lib/bindings/mirage-xen.pc
-@@ -1,6 +1,6 @@
--prefix=${pcfiledir}/../..
-+prefix=@out@
- exec_prefix=${prefix}
--libdir=${exec_prefix}/lib
-+libdir=@OCAMLFIND_DESTDIR@
- 
- Name: mirage-xen
- Version: 6.0.0
