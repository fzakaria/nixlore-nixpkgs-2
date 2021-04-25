From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: remove cypari2 override
Date: Sun, 25 Apr 2021 21:23:38 +0000
Message-ID: <120648.patch.e1ad2f5aa422@nixpkgs.nixlore.dev>
In-Reply-To: <120648@nixpkgs.nixlore.dev>
References: <120648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120648/commits/e1ad2f5aa42283e79d33f8c6c8bbc20927fc68fe
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c12ef05bda5bf3d31918ee97d717cd3221926e8c.
---
 pkgs/applications/science/math/sage/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
index ef89caef4d7b..e39db4b1ac2d 100644
--- a/pkgs/applications/science/math/sage/default.nix
+++ b/pkgs/applications/science/math/sage/default.nix
@@ -11,14 +11,6 @@ let
 
   python3 = pkgs.python3.override {
     packageOverrides = self: super: {
-      cypari2 = super.cypari2.overridePythonAttrs (oldAttrs: rec {
-        version = "2.1.1";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "df1ef62e771ec36e5a456f5fc8b51bc6745b70f0efdd0c7a30c3f0b5f1fb93db";
-        };
-      });
-
       # `sagelib`, i.e. all of sage except some wrappers and runtime dependencies
       sagelib = self.callPackage ./sagelib.nix {
         inherit flint arb;
