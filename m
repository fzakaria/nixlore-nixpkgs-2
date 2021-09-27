From: =?utf-8?q?TG_=E2=8A=97_=CE=98?= <*@tg-x.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.x509: 0.14.0 -> 0.15.0; ocamlPackages.macaddr: 5.1.0 -> 5.2.0
Date: Mon, 27 Sep 2021 16:31:39 +0000
Message-ID: <139644.patch.e9119f509c90@nixpkgs.nixlore.dev>
In-Reply-To: <139644@nixpkgs.nixlore.dev>
References: <139644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139644/commits/e9119f509c90d673bb99bf72c7fd219992fe4f6a
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/macaddr/default.nix            | 12 +++++++-----
 pkgs/development/ocaml-modules/x509/default.nix  | 16 +++++++++-------
 2 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/macaddr/default.nix b/pkgs/development/ocaml-modules/macaddr/default.nix
index 4f6f2e4287f5..293d901ebe23 100644
--- a/pkgs/development/ocaml-modules/macaddr/default.nix
+++ b/pkgs/development/ocaml-modules/macaddr/default.nix
@@ -1,18 +1,20 @@
-{ lib, fetchurl, buildDunePackage
+{ lib, fetchFromGitHub, buildDunePackage
 , ppx_sexp_conv, ounit
 }:
 
 buildDunePackage rec {
   pname = "macaddr";
-  version = "5.1.0";
+  version = "5.2.0";
 
   useDune2 = true;
 
   minimumOCamlVersion = "4.04";
 
-  src = fetchurl {
-    url = "https://github.com/mirage/ocaml-ipaddr/releases/download/v${version}/ipaddr-v${version}.tbz";
-    sha256 = "7e9328222c1a5f39b0751baecd7e27a842bdb0082fd48126eacbbad8816fbf5a";
+  src = fetchFromGitHub {
+    owner = "mirage";
+    repo = "ocaml-ipaddr";
+    rev = "v${version}";
+    sha256 = "QE2OxeFS7Vo4fmosFjKJG/nqEvVxb80y86c+Dg4Kpa8=";
   };
 
   checkInputs = [ ppx_sexp_conv ounit ];
diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
index 85209098559a..4fb09091aae8 100644
--- a/pkgs/development/ocaml-modules/x509/default.nix
+++ b/pkgs/development/ocaml-modules/x509/default.nix
@@ -1,24 +1,26 @@
-{ lib, fetchurl, buildDunePackage
+{ lib, fetchFromGitHub, buildDunePackage
 , alcotest, cstruct-unix
 , asn1-combinators, domain-name, fmt, gmap, pbkdf, rresult, mirage-crypto, mirage-crypto-ec, mirage-crypto-pk
-, logs, base64
+, logs, base64, ipaddr
 }:
 
 buildDunePackage rec {
   minimumOCamlVersion = "4.07";
 
   pname = "x509";
-  version = "0.14.0";
+  version = "0.15.0";
 
-  src = fetchurl {
-    url = "https://github.com/mirleft/ocaml-x509/releases/download/v${version}/x509-v${version}.tbz";
-    sha256 = "9b42f34171261b2193ee662f096566c48c48e087949c186c288f90c9b3b9f498";
+  src = fetchFromGitHub {
+    owner = "mirleft";
+    repo = "ocaml-x509";
+    rev = "v${version}";
+    sha256 = "7QjcGHbsilvy1Kw62t9TDib+92BULyoBiwBwe91GPeY=";
   };
 
   useDune2 = true;
 
   buildInputs = [ alcotest cstruct-unix ];
-  propagatedBuildInputs = [ asn1-combinators domain-name fmt gmap mirage-crypto mirage-crypto-pk mirage-crypto-ec pbkdf rresult logs base64 ];
+  propagatedBuildInputs = [ asn1-combinators domain-name fmt gmap mirage-crypto mirage-crypto-pk mirage-crypto-ec pbkdf rresult logs base64 ipaddr ];
 
   doCheck = true;
 
