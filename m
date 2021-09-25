From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] comby: nixpkgs-fmt
Date: Sat, 25 Sep 2021 09:40:45 +0000
Message-ID: <139408.patch.2fb9f65c0a1c@nixpkgs.nixlore.dev>
In-Reply-To: <139408@nixpkgs.nixlore.dev>
References: <139408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139408/commits/2fb9f65c0a1c9d6624b5c0a237b3eaa9d14b8dcd
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/comby/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
index ca0a24133045..6023d55ec128 100644
--- a/pkgs/development/tools/comby/default.nix
+++ b/pkgs/development/tools/comby/default.nix
@@ -1,5 +1,15 @@
-{ ocamlPackages, fetchFromGitHub, lib, zlib, pkg-config, cacert, gmp, libev
-, autoconf, sqlite, stdenv }:
+{ ocamlPackages
+, fetchFromGitHub
+, lib
+, zlib
+, pkg-config
+, cacert
+, gmp
+, libev
+, autoconf
+, sqlite
+, stdenv
+}:
 let
   mkCombyPackage = { pname, extraBuildInputs ? [ ], extraNativeInputs ? [ ] }:
     ocamlPackages.buildDunePackage rec {
@@ -41,7 +51,8 @@ let
     };
 
   combyKernel = mkCombyPackage { pname = "comby-kernel"; };
-in mkCombyPackage {
+in
+mkCombyPackage {
   pname = "comby";
 
   extraBuildInputs = [
@@ -62,6 +73,7 @@ in mkCombyPackage {
     ocamlPackages.lwt_react
     ocamlPackages.tls
     combyKernel
+    combySemantic
   ] ++ (if !stdenv.isAarch32 && !stdenv.isAarch64 then
     [ ocamlPackages.hack_parallel ]
   else
