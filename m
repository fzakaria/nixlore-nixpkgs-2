From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libimagequant: add pillow as reverse dependency to passthru.tests
Date: Sun, 22 Jan 2023 19:55:13 +0000
Message-ID: <212160.patch.8c4cb4ae3187@nixpkgs.nixlore.dev>
In-Reply-To: <212160@nixpkgs.nixlore.dev>
References: <212160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212160/commits/8c4cb4ae3187593e84e6237f88030b2b0a656216
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libimagequant/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libimagequant/default.nix b/pkgs/development/libraries/libimagequant/default.nix
index f657e687ce7b..825c442eb6c9 100644
--- a/pkgs/development/libraries/libimagequant/default.nix
+++ b/pkgs/development/libraries/libimagequant/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, fetchurl, rust, rustPlatform, cargo-c }:
+{ lib, stdenv, fetchFromGitHub, fetchurl, rust, rustPlatform, cargo-c, python3 }:
 
 let
   rustTargetPlatformSpec = rust.toRustTargetSpec stdenv.hostPlatform;
@@ -40,6 +40,10 @@ rustPlatform.buildRustPackage rec {
     popd
   '';
 
+  passthru.tests = {
+    inherit (python3.pkgs) pillow;
+  };
+
   meta = with lib; {
     homepage = "https://pngquant.org/lib/";
     description = "Image quantization library";
