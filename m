From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive/bin: remove unnecessary parentheses
Date: Thu, 06 Apr 2023 19:45:50 +0000
Message-ID: <225036.patch.353c38092a31@nixpkgs.nixlore.dev>
In-Reply-To: <225036@nixpkgs.nixlore.dev>
References: <225036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225036/commits/353c38092a3135ef26285d0c5e91c16dda32e4fe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested here:

  https://github.com/NixOS/nixpkgs/pull/223303#pullrequestreview-1374897294

These parentheses are unnecessary.  No change to eval.
---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 0513c5de61bd..59fe64072fd8 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -41,7 +41,7 @@ let
     '' +
     # when cross compiling, we must use himktables from PATH
     # (i.e. from buildPackages.texlive.bin.core.dev)
-    lib.optionalString (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform))  ''
+    lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)  ''
       sed -i 's|\./himktables|himktables|' texk/web2c/Makefile.in
     ''
 ;
@@ -85,7 +85,7 @@ core = stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-  ] ++ lib.optionals (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) [
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     # configure: error: tangle was not found but is required when cross-compiling.
     # dev (himktables) is used when building hitex to generate the additional source file hitables.c
     texlive.bin.core
@@ -238,7 +238,7 @@ core-big = stdenv.mkDerivation { #TODO: upmendex
         else
           extraConfig=""
         fi
-  '' + lib.optionalString (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform))
+  '' + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)
     # results of the tests performed by the configure scripts are
     # toolchain-dependent, so native components and cross components cannot use
     # the same cached test results.
