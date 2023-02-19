From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] mkDerivation: Keep legacy name semantics
Date: Sun, 19 Feb 2023 23:31:04 +0000
Message-ID: <217243.patch.d02174bce3eb@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/d02174bce3eb7ed1b562df06e51b2b9ba9d3bc55
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids a mass-rebuild as many expressions currently use the
name+version pair instead of just a name.

The old meaning of name is based on the abused "name part" of store
paths, but there is no real reason for the attrset to use this odd
definition of name, except perhaps strong backward compatibility.
---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 50f6ab621fcb..f96f68e0910c 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -605,7 +605,7 @@ lib.extendDerivation
         type = "derivation";
         inherit outputName outputs;
         inherit (strict) drvPath;
-        name = drvAttrs.pname or drvAttrs.name;
+        inherit (drvAttrs) name;
         outPath = strict.${outputName};
       }
   );
