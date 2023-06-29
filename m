From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teyjus: unstable-2019-07-26 -> 2.1.1
Date: Thu, 29 Jun 2023 16:22:45 +0000
Message-ID: <240562.patch.a70a6a90f009@nixpkgs.nixlore.dev>
In-Reply-To: <240562@nixpkgs.nixlore.dev>
References: <240562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240562/commits/a70a6a90f0096d4d3f3ee1bc97068fb1ea0fede0
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/teyjus/default.nix | 30 +++++--------------
 .../compilers/teyjus/fix-lex-to-flex.patch    | 25 ----------------
 pkgs/top-level/all-packages.nix               |  4 ++-
 3 files changed, 11 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/compilers/teyjus/fix-lex-to-flex.patch

diff --git a/pkgs/development/compilers/teyjus/default.nix b/pkgs/development/compilers/teyjus/default.nix
index e8d2ffe17265..3a44a136b6e2 100644
--- a/pkgs/development/compilers/teyjus/default.nix
+++ b/pkgs/development/compilers/teyjus/default.nix
@@ -1,42 +1,28 @@
-{ lib, stdenv, fetchFromGitHub, omake, ocaml, flex, bison }:
+{ lib, fetchFromGitHub, buildDunePackage, flex, bison }:
 
-stdenv.mkDerivation rec {
+buildDunePackage rec {
   pname = "teyjus";
-  version = "unstable-2019-07-26";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "teyjus";
     repo = "teyjus";
-    rev = "e63f40aa9f1d0ea5e7bac41aae5e479c3616545c";
-    sha256 = "sha256-gaAWKd5/DZrIPaaQzx9l0KtCMW9LPw17vvNPsnopZA0=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-N4XKDd0NFr501PYUdb7PM2sWh0uD1/SUFXoMr10f064=";
   };
 
-  patches = [
-    ./fix-lex-to-flex.patch
-  ];
-
-  postPatch = ''
-    sed -i "/TST/d" source/OMakefile
-    rm -rf source/front/caml
-  '';
-
   strictDeps = true;
 
-  nativeBuildInputs = [ omake ocaml flex bison ];
+  nativeBuildInputs = [ flex bison ];
 
   hardeningDisable = [ "format" ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${ocaml}/include";
-
-  buildPhase = "omake all";
-
-  checkPhase = "omake check";
-
-  installPhase = "mkdir -p $out/bin && cp tj* $out/bin";
+  doCheck = true;
 
   meta = with lib; {
     description = "An efficient implementation of the Lambda Prolog language";
     homepage = "https://github.com/teyjus/teyjus";
+    changelog = "https://github.com/teyjus/teyjus/releases/tag/v${version}";
     license = lib.licenses.gpl3;
     maintainers = [ maintainers.bcdarwin ];
     platforms = platforms.unix;
diff --git a/pkgs/development/compilers/teyjus/fix-lex-to-flex.patch b/pkgs/development/compilers/teyjus/fix-lex-to-flex.patch
deleted file mode 100644
index fa82d80633ad..000000000000
--- a/pkgs/development/compilers/teyjus/fix-lex-to-flex.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/source/OMakefile b/source/OMakefile
-index e6bd37e..1bbc0a8 100644
---- a/source/OMakefile
-+++ b/source/OMakefile
-@@ -184,6 +184,12 @@ DEP_MAIN = $(FNT)/dependfront
- PAR_MAIN = $(FNT)/parsefront
- 
- ############################################################
-+# Nixpkgs specific changes
-+#
-+
-+LEX = flex
-+
-+############################################################
- # Platform specific changes
- #
- 
-@@ -194,7 +200,6 @@ if $(mem $(SYSNAME), Linux)
- 
- if $(mem $(OSTYPE), Cygwin Win32)
-     YACC = bison -by
--    LEX = flex
-     CC = i686-pc-mingw32-gcc
-     INC_C[] += $(INC)/byteswap $(INC)/search
-     export
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e784530271dc..d6212e16241f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16950,7 +16950,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa Foundation;
   };
 
-  teyjus = callPackage ../development/compilers/teyjus { };
+  teyjus = callPackage ../development/compilers/teyjus {
+    inherit (ocamlPackages) buildDunePackage;
+  };
 
   thrust = callPackage ../development/tools/thrust {
     gconf = gnome2.GConf;
