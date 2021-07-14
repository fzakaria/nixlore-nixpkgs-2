From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "google-fonts: unstable-2021-01-19 -> unstable-2021-06-12"
Date: Wed, 14 Jul 2021 18:44:38 +0000
Message-ID: <130209.patch.9727d26617c0@nixpkgs.nixlore.dev>
In-Reply-To: <130209@nixpkgs.nixlore.dev>
References: <130209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130209/commits/9727d26617c099c787a08c2a0acdc4fe2065db34
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 77a7b33804dffbdaa1d513351d865b0c6942abed.
---
 pkgs/data/fonts/google-fonts/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
index 9689fddd3913..210902a0e71e 100644
--- a/pkgs/data/fonts/google-fonts/default.nix
+++ b/pkgs/data/fonts/google-fonts/default.nix
@@ -1,18 +1,22 @@
-{ lib, stdenvNoCC, fetchFromGitHub }:
+{ lib
+, stdenv
+, fetchFromGitHub }:
 
-stdenvNoCC.mkDerivation {
+stdenv.mkDerivation {
   pname = "google-fonts";
-  version = "unstable-2021-06-12";
+  version = "unstable-2021-01-19";
 
   outputs = [ "out" "adobeBlank" ];
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "fonts";
-    rev = "370c795d7e5f9b02db9a793c2779e2c8f94c6adc";
-    sha256 = "sha256-XKjxmupY2KuefCtKZMXWaba1TnNwdYM/P0xGXOtBGmM=";
+    rev = "a3a831f0fe44cd58465c6937ea06873728f2ba0d";
+    sha256 = "19abx2bj7mkysv2ihr43m3kpyf6kv6v2qjlm1skxc82rb72xqhix";
   };
 
+  phases = [ "unpackPhase" "patchPhase" "installPhase" ];
+
   patchPhase = ''
     # These directories need to be removed because they contain
     # older or duplicate versions of fonts also present in other
@@ -29,8 +33,6 @@ stdenvNoCC.mkDerivation {
     fi
   '';
 
-  dontBuild = true;
-
   installPhase = ''
     adobeBlankDest=$adobeBlank/share/fonts/truetype
     install -m 444 -Dt $adobeBlankDest ofl/adobeblank/AdobeBlank-Regular.ttf
