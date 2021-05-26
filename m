From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Disable -pie for a few more ocaml-implemented binaries
Date: Wed, 26 May 2021 13:54:11 +0000
Message-ID: <124498.patch.6dce189bdb83@nixpkgs.nixlore.dev>
In-Reply-To: <124498@nixpkgs.nixlore.dev>
References: <124498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124498/commits/6dce189bdb8370e36392053eab7bc7527515eabd
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/generic.nix        | 1 -
 pkgs/development/ocaml-modules/menhir/generic.nix   | 2 ++
 pkgs/development/ocaml-modules/wasm/default.nix     | 2 ++
 pkgs/development/tools/ocaml/ocamlbuild/default.nix | 2 ++
 4 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index ccf56140cf30..0777e1ee1df8 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation (args // {
 
   hardeningDisable = stdenv.lib.optional stdenv.targetPlatform.isMusl "pie";
 
-
   buildFlags = [ "world" ] ++ optionals useNativeCompilers [ "bootstrap" "world.opt" ];
   buildInputs = optional (!lib.versionAtLeast version "4.07") ncurses
     ++ optionals useX11 [ libX11 xorgproto ];
diff --git a/pkgs/development/ocaml-modules/menhir/generic.nix b/pkgs/development/ocaml-modules/menhir/generic.nix
index a917d634a19c..b4bce3898f11 100644
--- a/pkgs/development/ocaml-modules/menhir/generic.nix
+++ b/pkgs/development/ocaml-modules/menhir/generic.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation {
 
   createFindlibDestdir = true;
 
+  hardeningDisable = stdenv.lib.optional stdenv.targetPlatform.isMusl "pie";
+
   preBuild = ''
     # fix makefiles.
     RM=$(type -p rm)
diff --git a/pkgs/development/ocaml-modules/wasm/default.nix b/pkgs/development/ocaml-modules/wasm/default.nix
index c89449264889..33d327d6b4b9 100644
--- a/pkgs/development/ocaml-modules/wasm/default.nix
+++ b/pkgs/development/ocaml-modules/wasm/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ocaml findlib ocamlbuild ];
 
+  hardeningDisable = stdenv.lib.optional stdenv.targetPlatform.isMusl "pie";
+
   makeFlags = [ "-C" "interpreter" ];
 
   createFindlibDestdir = true;
diff --git a/pkgs/development/tools/ocaml/ocamlbuild/default.nix b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
index c74794b35c95..709bb37f4a4f 100644
--- a/pkgs/development/tools/ocaml/ocamlbuild/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib ];
 
+  hardeningDisable = stdenv.lib.optional stdenv.targetPlatform.isMusl "pie";
+
   configurePhase = ''
   make -f configure.make Makefile.config \
     "OCAMLBUILD_PREFIX=$out" \
