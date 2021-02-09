From: "Aaron VonderHaar" <gruen0aermel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] elm-format: simplify the nix expression
Date: Tue, 09 Feb 2021 03:57:17 +0000
Message-ID: <112457.patch.bdf0239c3f83@nixpkgs.nixlore.dev>
In-Reply-To: <112457@nixpkgs.nixlore.dev>
References: <112457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112457/commits/bdf0239c3f83ee985901e930d87659731e02c8e2
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/packages/elm-format.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-format.nix b/pkgs/development/compilers/elm/packages/elm-format.nix
index 2d2cbcf3bc94..6b583a6edde2 100644
--- a/pkgs/development/compilers/elm/packages/elm-format.nix
+++ b/pkgs/development/compilers/elm/packages/elm-format.nix
@@ -3,7 +3,7 @@
 , lib, mtl, optparse-applicative, parsec, QuickCheck, quickcheck-io
 , relude, tasty, tasty-hspec, tasty-hunit, tasty-quickcheck, text
 }:
-mkDerivation {
+mkDerivation rec {
   pname = "elm-format";
   version = "0.8.5";
   src = fetchgit {
@@ -34,7 +34,7 @@ mkDerivation {
     module Build_elm_format where
 
     gitDescribe :: String
-    gitDescribe = "0.8.5"
+    gitDescribe = "${version}"
     EOHS
   '';
 }
