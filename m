From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch: 1.5.1 -> 1.6.0
Date: Wed, 29 Jul 2020 06:42:44 +0000
Message-ID: <94156.patch.f9767eefeaa9@nixpkgs.nixlore.dev>
In-Reply-To: <94156@nixpkgs.nixlore.dev>
References: <94156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94156/commits/f9767eefeaa914d549915481d90ad17c3a8bce9c
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/pytorch/pytorch/releases/tag/v1.6.0
---
 pkgs/development/python-modules/pytorch/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index efe6400fcbda..4eabaf26f772 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -104,7 +104,7 @@ let
     "LD_LIBRARY_PATH=${cudaStub}\${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH ";
 
 in buildPythonPackage rec {
-  version = "1.5.1";
+  version = "1.6.0";
   pname = "pytorch";
   disabled = !isPy3k;
 
@@ -119,7 +119,7 @@ in buildPythonPackage rec {
     repo   = "pytorch";
     rev    = "v${version}";
     fetchSubmodules = true;
-    sha256 = "1xjbn4hi96m7xslv3p2jc6qcsng0fx3w1m6isqfah81piljf8wng";
+    sha256 = "14hhjsi6fnpaw9m1a3bhvdinsks6fhss6bbcrfk6jgns64abqdaz";
   };
 
   patches = lib.optionals stdenv.isAarch64 [
@@ -129,7 +129,7 @@ in buildPythonPackage rec {
     # Fix from:
     # https://github.com/pytorch/pytorch/pull/40584
     #
-    # This patch can be removed with the next major version (1.6.0).
+    # This patch can be removed with the next major version (1.7.0).
     (fetchpatch {
       name = "qnnpack-neon-fix.patch";
       url = "https://github.com/pytorch/pytorch/commit/7676682584d0caf9243bce74ea0a88711ec4a807.diff";
