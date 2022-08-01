From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/68] ocamlPackages.awa: 0.1.0 -> 0.1.1
Date: Mon, 01 Aug 2022 01:26:07 +0000
Message-ID: <184394.patch.1cdde08a01ba@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/1cdde08a01badb74664f69fed563a360a131ddf0
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/awa/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/awa/default.nix b/pkgs/development/ocaml-modules/awa/default.nix
index 4ba54c48d2e3..2f6b2472a584 100644
--- a/pkgs/development/ocaml-modules/awa/default.nix
+++ b/pkgs/development/ocaml-modules/awa/default.nix
@@ -2,19 +2,19 @@
 , ppx_sexp_conv, ppx_cstruct
 , mirage-crypto, mirage-crypto-ec, mirage-crypto-rng, mirage-crypto-pk
 , x509, cstruct, cstruct-unix, cstruct-sexp, sexplib, eqaf
-, rresult, mtime, logs, fmt, cmdliner, base64
+, rresult, mtime, logs, fmt, cmdliner_1_1, base64
 , zarith
 }:
 
 buildDunePackage rec {
   pname = "awa";
-  version = "0.1.0";
+  version = "0.1.1";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mirage/awa-ssh/releases/download/v${version}/awa-${version}.tbz";
-    sha256 = "sha256-aPnFDp52oYVHr/56lFw0gtVJ0KvHawyM5FGtpHPOVY8=";
+    sha256 = "sha256-ae1gTx3Emmkof/2Gnhq0d5RyfkFx21hHkVEVgyPdXuo=";
   };
 
   nativeBuildInputs = [ ppx_cstruct ];
@@ -27,7 +27,7 @@ buildDunePackage rec {
   ];
 
   doCheck = true;
-  checkInputs = [ cstruct-unix cmdliner fmt ];
+  checkInputs = [ cstruct-unix cmdliner_1_1 fmt ];
 
   meta = with lib; {
     description = "SSH implementation in OCaml";
