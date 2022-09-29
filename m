From: "silverraven691" <83398574+silverraven691@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktlint: add gnused to the script's path
Date: Thu, 29 Sep 2022 15:55:30 +0000
Message-ID: <193544.patch.9a6e44a685e7@nixpkgs.nixlore.dev>
In-Reply-To: <193544@nixpkgs.nixlore.dev>
References: <193544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193544/commits/9a6e44a685e750fd8b15623ebd964a4ad9b7615a
X-GitHub-Login: silverraven691
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of ktlint 0.44.0, the startup script makes use of `sed`, if the latter is not available in the path, the program fails silently.

https://github.com/pinterest/ktlint/commit/f72be11d214e6b809f9977ef175e4162e7197541
(cherry picked from commit 80eaa7f2a37e6ee3484c5f3c8f04d4a686434aae)
---
 pkgs/development/tools/ktlint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ktlint/default.nix b/pkgs/development/tools/ktlint/default.nix
index 0f75662d7076..f661eb96b9ff 100644
--- a/pkgs/development/tools/ktlint/default.nix
+++ b/pkgs/development/tools/ktlint/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, jre_headless }:
+{ lib, stdenv, fetchurl, makeWrapper, jre_headless, gnused }:
 
 stdenv.mkDerivation rec {
   pname = "ktlint";
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    wrapProgram $out/bin/ktlint --prefix PATH : "${jre_headless}/bin"
+    wrapProgram $out/bin/ktlint --prefix PATH : "${lib.makeBinPath [ jre_headless gnused ]}"
   '';
 
   meta = with lib; {
