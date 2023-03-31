From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coaPackages.compcert: fix ocamlPackages -> coq.ocamlPackages
Date: Fri, 31 Mar 2023 18:34:59 +0000
Message-ID: <224110.patch.ccc8699c92e4@nixpkgs.nixlore.dev>
In-Reply-To: <224110@nixpkgs.nixlore.dev>
References: <224110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224110/commits/ccc8699c92e444ffbb1b8bd81d44ecf0e0633780
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 pkgs/development/coq-modules/compcert/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/compcert/default.nix b/pkgs/development/coq-modules/compcert/default.nix
index acde0cdb84c5..b61f757d5818 100644
--- a/pkgs/development/coq-modules/compcert/default.nix
+++ b/pkgs/development/coq-modules/compcert/default.nix
@@ -1,11 +1,13 @@
-{ lib, fetchzip, mkCoqDerivation
-, coq, flocq, compcert
-, ocamlPackages, fetchpatch, makeWrapper, coq2html
+{ lib, mkCoqDerivation
+, coq, flocq
+, fetchpatch, makeWrapper, coq2html
 , stdenv, tools ? stdenv.cc
 , version ? null
 }:
 
-let compcert = mkCoqDerivation rec {
+let compcert = 
+  let ocamlPackages = coq.ocamlPackages; in
+  mkCoqDerivation {
 
   pname = "compcert";
   owner = "AbsInt";
