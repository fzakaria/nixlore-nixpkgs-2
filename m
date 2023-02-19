From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] lib/customisation.nix: Refactor: convert if to or
Date: Sun, 19 Feb 2023 23:31:08 +0000
Message-ID: <217243.patch.bc10d5956aee@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/bc10d5956aeedc8c6352eda9e07db1137df42444
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be faster.
---
 lib/customisation.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index ea7e234e79a2..9c00d2e04766 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -218,19 +218,15 @@ rec {
             inherit outputName;
             outputSpecified = true;
             drvPath = assert condition;
-              if isAttrs drv.${outputName}
-              then
-                drv.${outputName}.drvPath
-              else
-                assert isString drv.${outputName};
-                drv.${outputName};
+              drv.${outputName}.drvPath or (
+                assert isString drv.drvPath;
+                drv.drvPath
+              );
             outPath = assert condition;
-              if isAttrs drv.${outputName}
-              then
-                drv.${outputName}.outPath
-              else
+              drv.${outputName}.outPath or (
                 assert isString drv.${outputName};
-                drv.${outputName};
+                drv.${outputName}
+              );
           } //
             # TODO: give the derivation control over the outputs.
             #       `overrideAttrs` may not be the only attribute that needs
