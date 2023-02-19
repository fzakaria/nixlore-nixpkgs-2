From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] make-derivation.nix: Inline genAttrs
Date: Sun, 19 Feb 2023 23:31:09 +0000
Message-ID: <217243.patch.2db600e96b63@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/2db600e96b636773d003202a73ca9b72372a0160
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hoping to squeeze some performance out of this.
---
 pkgs/stdenv/generic/make-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 80b47d0d631f..562b9aebcc5a 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -601,7 +601,10 @@ lib.extendDerivation
         then builtins.intersectAttrs { version = null; } drvAttrs
         else drvAttrs // { inherit drvAttrs; }
       )
-      // lib.genAttrs outputs (o: strict.${o})
+      // builtins.listToAttrs (map (outputName: {
+          name = outputName;
+          value = strict.${outputName};
+        }) outputs)
       // {
         type = "derivation";
         inherit outputName outputs;
