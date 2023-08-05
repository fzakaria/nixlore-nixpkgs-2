From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: use disallowedReferences
Date: Sat, 05 Aug 2023 03:47:52 +0000
Message-ID: <247268.patch.e6be78f87c28@nixpkgs.nixlore.dev>
In-Reply-To: <247268@nixpkgs.nixlore.dev>
References: <247268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247268/commits/e6be78f87c28baa2d8b187159e14b2e67ed9f758
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of a custom postFixup.

NOTE: This now applies to all outputs, not just out and etc.
---
 pkgs/development/libraries/openssl/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index c9f7b46a6cad..e66a2ea7b9e0 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -206,14 +206,7 @@ let
       ${lib.optionalString (conf != null) "cat ${conf} > $etc/etc/ssl/openssl.cnf"}
     '';
 
-    postFixup = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
-      # Check to make sure the main output and the static runtime dependencies
-      # don't depend on perl
-      if grep -r '${buildPackages.perl}' $out $etc; then
-        echo "Found an erroneous dependency on perl ^^^" >&2
-        exit 1
-      fi
-    '';
+    disallowedReferences = [ buildPackages.perl ];
 
     passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
