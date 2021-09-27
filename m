From: =?utf-8?q?TG_=E2=8A=97_=CE=98?= <*@tg-x.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.tls: 0.13.2 -> 0.14.1
Date: Mon, 27 Sep 2021 16:31:40 +0000
Message-ID: <139644.patch.c010933a73ab@nixpkgs.nixlore.dev>
In-Reply-To: <139644@nixpkgs.nixlore.dev>
References: <139644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139644/commits/c010933a73ab232b3e242c0cc405bee28bf5ca1f
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tls/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tls/default.nix b/pkgs/development/ocaml-modules/tls/default.nix
index 5a5479c9fe85..ff056d2933d1 100644
--- a/pkgs/development/ocaml-modules/tls/default.nix
+++ b/pkgs/development/ocaml-modules/tls/default.nix
@@ -1,15 +1,17 @@
-{ lib, fetchurl, buildDunePackage
+{ lib, fetchFromGitHub, buildDunePackage
 , cstruct, cstruct-sexp, domain-name, fmt, ppx_cstruct, ppx_sexp_conv, logs, hkdf, mirage-crypto, mirage-crypto-ec, mirage-crypto-pk, mirage-crypto-rng, ocaml_lwt, ptime, rresult, sexplib, x509
 , alcotest, cstruct-unix, ounit2, randomconv
 }:
 
 buildDunePackage rec {
   pname = "tls";
-  version = "0.13.2";
+  version = "0.14.1";
 
-  src = fetchurl {
-    url = "https://github.com/mirleft/ocaml-tls/releases/download/v${version}/tls-v${version}.tbz";
-    sha256 = "sha256-IE6Fuvem8A3lZ/M8GLNYNwCG+v7BbPQ4QdYS+fKT50c=";
+  src = fetchFromGitHub {
+    owner = "mirleft";
+    repo = "ocaml-tls";
+    rev = "v${version}";
+    sha256 = "vzWFGSvymliUwkyeaF3BIIq8VO5MTnKLUzm7mI34c5g=";
   };
 
   minimumOCamlVersion = "4.08";
