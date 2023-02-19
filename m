From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] mkDerivation: Add outputs to __cleanAttrs packages
Date: Sun, 19 Feb 2023 23:31:01 +0000
Message-ID: <217243.patch.416741d3753f@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/416741d3753f1fb19dd0db852dfa538eb0f05c1b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 1a9dc749c314..50f6ab621fcb 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -603,7 +603,7 @@ lib.extendDerivation
       // builtins.intersectAttrs { version = null; } drvAttrs
       // {
         type = "derivation";
-        inherit outputName;
+        inherit outputName outputs;
         inherit (strict) drvPath;
         name = drvAttrs.pname or drvAttrs.name;
         outPath = strict.${outputName};
