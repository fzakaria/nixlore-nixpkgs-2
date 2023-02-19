From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] make-derivation.nix: Save another `//`
Date: Sun, 19 Feb 2023 23:31:10 +0000
Message-ID: <217243.patch.7458ee07ca73@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/7458ee07ca738c298519c9597e808007fa508734
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hoping to squeeze some performance out of this.
---
 pkgs/stdenv/generic/make-derivation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 562b9aebcc5a..8a8b4d88cd01 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -599,7 +599,7 @@ lib.extendDerivation
       (
         if attrs.__cleanAttrs or false
         then builtins.intersectAttrs { version = null; } drvAttrs
-        else drvAttrs // { inherit drvAttrs; }
+        else drvAttrs
       )
       // builtins.listToAttrs (map (outputName: {
           name = outputName;
@@ -610,6 +610,7 @@ lib.extendDerivation
         inherit outputName outputs;
         inherit (strict) drvPath;
         inherit (drvAttrs) name;
+        ${if attrs.__cleanAttrs or false then null else "drvAttrs"} = drvAttrs;
         outPath = strict.${outputName};
       }
   );
