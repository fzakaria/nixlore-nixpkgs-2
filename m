From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/31] clpm: fix build
Date: Tue, 28 Feb 2023 20:03:06 +0000
Message-ID: <218870.patch.218b8ac2a90f@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870/commits/218b8ac2a90f021c3f44c1dfd5a5264d384b873d
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wasn't building because of a too new version of SBCL
---
 pkgs/development/tools/clpm/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
index 9bed1569e1e8..8930815afdee 100644
--- a/pkgs/development/tools/clpm/default.nix
+++ b/pkgs/development/tools/clpm/default.nix
@@ -2,7 +2,9 @@
 , stdenv
 , fetchgit
 , wrapLisp
-, sbcl
+# Broken on newer versions:
+# https://gitlab.common-lisp.net/clpm/clpm/-/issues/51
+, sbcl_2_0_8
 , openssl
 }:
 
@@ -18,7 +20,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    sbcl
+    sbcl_2_0_8
   ];
 
   propagatedBuildInputs = [
@@ -40,7 +42,7 @@ stdenv.mkDerivation rec {
     # ld to complaing about `impure path used in link`.
     export HOME=$TMP
 
-    common-lisp.sh --script scripts/build-release.lisp
+    sbcl --script scripts/build-release.lisp
 
     runHook postBuild
   '';
