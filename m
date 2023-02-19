From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] make-derivation.nix: Remove a `//`
Date: Sun, 19 Feb 2023 23:31:05 +0000
Message-ID: <217243.patch.2377feb7cbe0@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/2377feb7cbe01dd412959381b654f27d7a581388
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index f96f68e0910c..93a5ca798e1d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -598,9 +598,12 @@ lib.extendDerivation
       outputs = drvAttrs.outputs or ["out"];
       outputName = lib.head outputs;
     in
-      lib.optionalAttrs (! attrs.__cleanAttrs or false) (drvAttrs // { inherit drvAttrs; })
+      (
+        if attrs.__cleanAttrs or false
+        then builtins.intersectAttrs { version = null; } drvAttrs
+        else drvAttrs // { inherit drvAttrs; }
+      )
       // lib.genAttrs outputs (o: strict.${o})
-      // builtins.intersectAttrs { version = null; } drvAttrs
       // {
         type = "derivation";
         inherit outputName outputs;
