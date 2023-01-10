From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coqPackages_8_13.smtcoq.cvc4: fix build by using older make
Date: Tue, 10 Jan 2023 10:04:43 +0000
Message-ID: <210013.patch.aedf8333bd48@nixpkgs.nixlore.dev>
In-Reply-To: <210013@nixpkgs.nixlore.dev>
References: <210013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210013/commits/aedf8333bd48d5853e6baaabfebc2d3b76d7574c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/smtcoq/cvc4.nix    | 5 +++--
 pkgs/development/coq-modules/smtcoq/default.nix | 3 +++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/smtcoq/cvc4.nix b/pkgs/development/coq-modules/smtcoq/cvc4.nix
index cbedf1658e4e..036feae5865c 100644
--- a/pkgs/development/coq-modules/smtcoq/cvc4.nix
+++ b/pkgs/development/coq-modules/smtcoq/cvc4.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, cln, fetchurl, gmp, swig, pkg-config
+{ lib, stdenv, cln, fetchurl, gmp, gnumake42, swig, pkg-config
 , libantlr3c, boost, autoreconfHook
 , python3
 }:
@@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "1iw793zsi48q91lxpf8xl8lnvv0jsj4whdad79rakywkm1gbs62w";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  # Build fails with GNUmake 4.4
+  nativeBuildInputs = [ autoreconfHook gnumake42 pkg-config ];
   buildInputs = [ gmp swig libantlr3c boost python3 ]
     ++ lib.optionals stdenv.isLinux [ cln ];
 
diff --git a/pkgs/development/coq-modules/smtcoq/default.nix b/pkgs/development/coq-modules/smtcoq/default.nix
index a09930a7c7cc..be8d18a717ab 100644
--- a/pkgs/development/coq-modules/smtcoq/default.nix
+++ b/pkgs/development/coq-modules/smtcoq/default.nix
@@ -31,6 +31,9 @@ mkCoqDerivation {
   mlPlugin = true;
   nativeBuildInputs = with coq.ocamlPackages; [ ocamlbuild ];
 
+  # This is meant to ease future troubleshooting of cvc4 build failures
+  passthru = { inherit cvc4; };
+
   meta = {
     description = "Communication between Coq and SAT/SMT solvers ";
     maintainers = with maintainers; [ siraben ];
