From: "Indexyz" <jiduye@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfish: bump to 1.48.3, fix ocaml lib
Date: Mon, 27 Jun 2022 06:49:56 +0000
Message-ID: <179299.patch.aa1beb1a72ff@nixpkgs.nixlore.dev>
In-Reply-To: <179299@nixpkgs.nixlore.dev>
References: <179299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179299/commits/aa1beb1a72ff358f89255288102ff35abefea908
X-GitHub-Login: 5aaee9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libguestfs/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
index d65ead78624c..8eef91f807e1 100644
--- a/pkgs/development/libraries/libguestfs/default.nix
+++ b/pkgs/development/libraries/libguestfs/default.nix
@@ -10,13 +10,16 @@
 assert appliance == null || lib.isDerivation appliance;
 assert javaSupport -> jdk != null;
 
+let
+  ocaml = ocamlPackages.ocaml;
+in
 stdenv.mkDerivation rec {
   pname = "libguestfs";
-  version = "1.48.0";
+  version = "1.48.3";
 
   src = fetchurl {
     url = "https://libguestfs.org/download/${lib.versions.majorMinor version}-stable/${pname}-${version}.tar.gz";
-    sha256 = "sha256-FoH93t/PSEym3uxUIwMwoy3vvTDCqx+BeI4lLLXQSCk=";
+    sha256 = "sha256-vSb7QOsSvrn932nDJo3U23p8x3g26uhSkgPUdlMUxqk=";
   };
 
   strictDeps = true;
@@ -38,9 +41,9 @@ stdenv.mkDerivation rec {
     substituteInPlace run.in        --replace '#!/bin/bash' '#!${stdenv.shell}'
     substituteInPlace ocaml-link.sh.in --replace '#!/bin/bash' '#!${stdenv.shell}'
 
-    # $(OCAMLLIB) is read-only "${ocamlPackages.ocaml}/lib/ocaml"
-    substituteInPlace ocaml/Makefile.am            --replace '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml'
-    substituteInPlace ocaml/Makefile.in            --replace '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml'
+    # $(OCAMLLIB) is read-only "${ocaml}/lib/ocaml/${ocaml.version}/site-lib"
+    substituteInPlace ocaml/Makefile.am            --replace '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml/${ocaml.version}/site-lib'
+    substituteInPlace ocaml/Makefile.in            --replace '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml/${ocaml.version}/site-lib'
 
     # some scripts hardcore /usr/bin/env which is not available in the build env
     patchShebangs .
