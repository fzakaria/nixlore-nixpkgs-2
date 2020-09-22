From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qrupdate: Add `which` to native build inputs
Date: Tue, 22 Sep 2020 21:27:01 +0000
Message-ID: <98499.patch.9c3f7ad85bf9@nixpkgs.nixlore.dev>
In-Reply-To: <98499@nixpkgs.nixlore.dev>
References: <98499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98499/commits/9c3f7ad85bf9f823a11d69c41c188135b2ebe7a8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build won't fail without it, but it's needed according to:
https://sourceforge.net/p/qrupdate/code/HEAD/tree/test/report_results
---
 pkgs/development/libraries/qrupdate/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/qrupdate/default.nix b/pkgs/development/libraries/qrupdate/default.nix
index 33d98a492cd8..99fe1289eae5 100644
--- a/pkgs/development/libraries/qrupdate/default.nix
+++ b/pkgs/development/libraries/qrupdate/default.nix
@@ -3,6 +3,7 @@
 , gfortran
 , blas
 , lapack
+, which
 }:
 stdenv.mkDerivation {
   name = "qrupdate-1.1.2";
@@ -33,6 +34,8 @@ stdenv.mkDerivation {
 
   buildInputs = [ gfortran blas lapack ];
 
+  nativeBuildInputs = [ which ];
+
   meta = with stdenv.lib; {
     description = "Library for fast updating of qr and cholesky decompositions";
     homepage = "https://sourceforge.net/projects/qrupdate/";
