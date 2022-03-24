From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/46] ligo: 0.36.0 -> 0.43.0
Date: Thu, 24 Mar 2022 17:37:29 +0000
Message-ID: <165661.patch.aef644a59486@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/aef644a59486a4d6ba196842b8995d52d4110811
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ligo/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index 36ec5bba2e20..4fce8c0bdc51 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -7,25 +7,24 @@
 
 coq.ocamlPackages.buildDunePackage rec {
   pname = "ligo";
-  version = "0.36.0";
+  version = "0.43.0";
   src = fetchFromGitLab {
     owner = "ligolang";
     repo = "ligo";
     rev = version;
-    sha256 = "0zx8ai79ha3npm3aybzgisil27v9i052cqdllfri0fsc67dig78b";
+    sha256 = "sha256-HnfVrfypav9UxXJ9cuD1DF7vUFUiAc4nkApoLIgLsWA=";
     fetchSubmodules = true;
   };
 
   # The build picks this up for ligo --version
   LIGO_VERSION = version;
 
-  useDune2 = true;
-
   strictDeps = true;
 
   nativeBuildInputs = [
     git
     coq
+    coq.ocamlPackages.crunch
     coq.ocamlPackages.menhir
     coq.ocamlPackages.ocaml-recovery-parser
   ];
@@ -46,6 +45,7 @@ coq.ocamlPackages.buildDunePackage rec {
     yojson
     getopt
     core
+    crunch
     pprint
     linenoise
 
@@ -56,11 +56,13 @@ coq.ocamlPackages.buildDunePackage rec {
 
     # vendored tezos' deps
     ctypes
+    ctypes_stubs_js
+    dune-configurator
     hacl-star
     hacl-star-raw
     lwt-canceler
     ipaddr
-    bls12-381-unix
+    bls12-381
     bls12-381-legacy
     ptime
     mtime
@@ -74,6 +76,8 @@ coq.ocamlPackages.buildDunePackage rec {
     irmin-pack
     ezjsonm
     data-encoding
+    pure-splitmix
+    zarith_stubs_js
   ];
 
   checkInputs = [
@@ -88,7 +92,7 @@ coq.ocamlPackages.buildDunePackage rec {
     downloadPage = "https://ligolang.org/docs/intro/installation";
     description = "A friendly Smart Contract Language for Tezos";
     license = licenses.mit;
-    platforms = [ "x86_64-linux" ];
+    platforms = coq.ocaml.meta.platforms;
     maintainers = with maintainers; [ ulrikstrid ];
   };
 }
