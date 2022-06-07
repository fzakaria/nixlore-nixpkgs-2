From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elpi: 1.14.1 -> 1.15.2
Date: Tue, 07 Jun 2022 08:57:20 +0000
Message-ID: <176681.patch.70af781e24bf@nixpkgs.nixlore.dev>
In-Reply-To: <176681@nixpkgs.nixlore.dev>
References: <176681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176681/commits/70af781e24bf05868a1e2088a05cdd42c47e16cf
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-elpi/default.nix |  3 ++-
 pkgs/development/ocaml-modules/elpi/default.nix   | 13 ++++++++++---
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index 03fe8c32d5c3..47f1c873af47 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -7,7 +7,7 @@ with builtins; with lib; let
     { case = "8.13"; out = { version = "1.13.7"; };}
     { case = "8.14"; out = { version = "1.13.7"; };}
     { case = "8.15"; out = { version = "1.14.1"; };}
-  ] { version = "1.14.1"; } );
+  ] {} );
 in mkCoqDerivation {
   pname = "elpi";
   repo  = "coq-elpi";
@@ -49,6 +49,7 @@ in mkCoqDerivation {
   releaseRev = v: "v${v}";
 
   mlPlugin = true;
+  extraNativeBuildInputs = [ which ];
   propagatedBuildInputs = [ elpi ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
index 40d1c3d9b31c..2a19bcc4c4e3 100644
--- a/pkgs/development/ocaml-modules/elpi/default.nix
+++ b/pkgs/development/ocaml-modules/elpi/default.nix
@@ -3,11 +3,14 @@
 , re, perl, ncurses
 , ppxlib, ppx_deriving
 , ppxlib_0_15, ppx_deriving_0_15
+, menhir, menhirLib
+, stdlib-shims
 , coqPackages
-, version ? "1.14.1"
+, version ? "1.15.2"
 }:
 with lib;
 let fetched = coqPackages.metaFetch ({
+    release."1.15.2".sha256 = "sha256-XgopNP83POFbMNyl2D+gY1rmqGg03o++Ngv3zJfCn2s=";
     release."1.14.1".sha256 = "sha256-BZPVL8ymjrE9kVGyf6bpc+GA2spS5JBpkUtZi04nPis=";
     release."1.13.7".sha256 = "10fnwz30bsvj7ii1vg4l1li5pd7n0qqmwj18snkdr5j9gk0apc1r";
     release."1.13.5".sha256 = "02a6r23mximrdvs6kgv6rp0r2dgk7zynbs99nn7lphw2c4189kka";
@@ -25,13 +28,17 @@ buildDunePackage rec {
 
   minimumOCamlVersion = "4.04";
 
+  nativeBuildInputs =
+    optional (lib.versionAtLeast version "1.15" || version == "dev") menhir;
   buildInputs = [ perl ncurses ];
 
-  propagatedBuildInputs = [ camlp5 re ]
+  propagatedBuildInputs = [ camlp5 re stdlib-shims ]
   ++ (if lib.versionAtLeast version "1.13" || version == "dev"
      then [ ppxlib ppx_deriving ]
      else [ ppxlib_0_15 ppx_deriving_0_15 ]
-  );
+  )
+  ++ optional (lib.versionAtLeast version "1.15" || version == "dev")
+       menhirLib;
 
   meta = {
     description = "Embeddable λProlog Interpreter";
