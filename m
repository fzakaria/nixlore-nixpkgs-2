From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] No stdenv.lib
Date: Wed, 26 May 2021 13:54:12 +0000
Message-ID: <124498.patch.2355376df558@nixpkgs.nixlore.dev>
In-Reply-To: <124498@nixpkgs.nixlore.dev>
References: <124498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124498/commits/2355376df558635106eb0b85cdcc7263feb4f800
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/generic.nix        | 2 +-
 pkgs/development/ocaml-modules/menhir/generic.nix   | 2 +-
 pkgs/development/ocaml-modules/wasm/default.nix     | 2 +-
 pkgs/development/tools/ocaml/ocamlbuild/default.nix | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index 0777e1ee1df8..4ff1b0ead725 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (args // {
   ++ optional spaceTimeSupport (flags "--enable-spacetime" "-spacetime")
   ;
 
-  hardeningDisable = stdenv.lib.optional stdenv.targetPlatform.isMusl "pie";
+  hardeningDisable = lib.optional stdenv.targetPlatform.isMusl "pie";
 
   buildFlags = [ "world" ] ++ optionals useNativeCompilers [ "bootstrap" "world.opt" ];
   buildInputs = optional (!lib.versionAtLeast version "4.07") ncurses
diff --git a/pkgs/development/ocaml-modules/menhir/generic.nix b/pkgs/development/ocaml-modules/menhir/generic.nix
index b4bce3898f11..a15452ec4907 100644
--- a/pkgs/development/ocaml-modules/menhir/generic.nix
+++ b/pkgs/development/ocaml-modules/menhir/generic.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
 
   createFindlibDestdir = true;
 
-  hardeningDisable = stdenv.lib.optional stdenv.targetPlatform.isMusl "pie";
+  hardeningDisable = lib.optional stdenv.targetPlatform.isMusl "pie";
 
   preBuild = ''
     # fix makefiles.
diff --git a/pkgs/development/ocaml-modules/wasm/default.nix b/pkgs/development/ocaml-modules/wasm/default.nix
index 33d327d6b4b9..27e6bbe73fa8 100644
--- a/pkgs/development/ocaml-modules/wasm/default.nix
+++ b/pkgs/development/ocaml-modules/wasm/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ocaml findlib ocamlbuild ];
 
-  hardeningDisable = stdenv.lib.optional stdenv.targetPlatform.isMusl "pie";
+  hardeningDisable = lib.optional stdenv.targetPlatform.isMusl "pie";
 
   makeFlags = [ "-C" "interpreter" ];
 
diff --git a/pkgs/development/tools/ocaml/ocamlbuild/default.nix b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
index 709bb37f4a4f..b7d0a08c010d 100644
--- a/pkgs/development/tools/ocaml/ocamlbuild/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib ];
 
-  hardeningDisable = stdenv.lib.optional stdenv.targetPlatform.isMusl "pie";
+  hardeningDisable = lib.optional stdenv.targetPlatform.isMusl "pie";
 
   configurePhase = ''
   make -f configure.make Makefile.config \
