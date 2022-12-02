From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hivex: build OCaml bindings
Date: Fri, 02 Dec 2022 12:03:56 +0000
Message-ID: <204098.patch.9a3b3eac3cd3@nixpkgs.nixlore.dev>
In-Reply-To: <204098@nixpkgs.nixlore.dev>
References: <204098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204098/commits/9a3b3eac3cd370eecb8d7bbac681f58582254dbf
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are used by libguestfs's optional appliance builder program.  I
haven't been able to get that working yet, but this is a prerequisite.
---
 pkgs/development/libraries/hivex/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/hivex/default.nix b/pkgs/development/libraries/hivex/default.nix
index ec94e53afa2c..650fd5bb6df1 100644
--- a/pkgs/development/libraries/hivex/default.nix
+++ b/pkgs/development/libraries/hivex/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config, autoreconfHook, makeWrapper, perlPackages
-, libxml2, libintl
+, ocamlPackages, libxml2, libintl
 }:
 
 stdenv.mkDerivation rec {
@@ -13,8 +13,14 @@ stdenv.mkDerivation rec {
 
   patches = [ ./hivex-syms.patch ];
 
+  postPatch = ''
+    substituteInPlace ocaml/Makefile.am \
+        --replace '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib'
+  '';
+
   strictDeps = true;
-  nativeBuildInputs = [ autoreconfHook makeWrapper perlPackages.perl pkg-config ];
+  nativeBuildInputs = [ autoreconfHook makeWrapper perlPackages.perl pkg-config ]
+  ++ (with ocamlPackages; [ ocaml findlib ]);
   buildInputs = [
     libxml2
   ]
