From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/31] mkDerivation: Add name and version to __cleanAttrs packages
Date: Sun, 19 Feb 2023 23:30:58 +0000
Message-ID: <217243.patch.b9e72585a7b1@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/b9e72585a7b11cf78fa06afc3b9b3706edcd320c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 2c1550b62e07..e68810dbb38a 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -597,11 +597,12 @@ lib.extendDerivation
     in
       lib.optionalAttrs (! attrs.__cleanAttrs or false) (drvAttrs // { inherit drvAttrs; })
       // lib.genAttrs outputs (o: strict.${o})
+      // builtins.intersectAttrs { version = null; } drvAttrs
       // {
         type = "derivation";
         inherit outputName;
         inherit (strict) drvPath;
-        inherit (drvAttrs) name;
+        name = drvAttrs.pname or drvAttrs.name;
         outPath = strict.${outputName};
       }
   );
