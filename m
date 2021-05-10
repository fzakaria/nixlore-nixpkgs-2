From: "Andrew Brooks" <andrew.brooks@flightaware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/34] tcltls: Simplify package with tcl.mkTclDerivation
Date: Mon, 10 May 2021 17:14:42 +0000
Message-ID: <122472.patch.5f3066af19a4@nixpkgs.nixlore.dev>
In-Reply-To: <122472@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472/commits/5f3066af19a46a64e59bf2b0a62c1b60d49456e0
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tcltls/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/tcltls/default.nix b/pkgs/development/libraries/tcltls/default.nix
index e88358bbce0a..3fac78724ea2 100644
--- a/pkgs/development/libraries/tcltls/default.nix
+++ b/pkgs/development/libraries/tcltls/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, tcl, openssl }:
 
-stdenv.mkDerivation rec {
+tcl.mkTclDerivation rec {
   pname = "tcltls";
   version = "1.6.7";
 
@@ -9,22 +9,12 @@ stdenv.mkDerivation rec {
     sha256 = "1f53sfcnrridjl5ayrq1xrqkahs8khf8c3d0m2brndbhahzdw6ai";
   };
 
-  buildInputs = [ tcl openssl ];
+  buildInputs = [ openssl ];
 
   configureFlags = [
-    "--with-tcl=${tcl}/lib"
-    "--with-tclinclude=${tcl}/include"
     "--with-ssl-dir=${openssl.dev}"
   ];
 
-  preConfigure = ''
-    configureFlags="--exec_prefix=$prefix $configureFlags"
-  '';
-
-  passthru = {
-    libPrefix = "tls${version}";
-  };
-
   meta = {
     homepage = "http://tls.sourceforge.net/";
     description = "An OpenSSL / RSA-bsafe Tcl extension";
