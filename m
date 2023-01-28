From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] exendDerivation: perform conditionDrv upon coercion to string
Date: Sat, 28 Jan 2023 07:30:25 +0000
Message-ID: <213096.patch.9f98be5621d2@nixpkgs.nixlore.dev>
In-Reply-To: <213096@nixpkgs.nixlore.dev>
References: <213096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213096/commits/9f98be5621d2c00c0f558d722998af147ecf3f10
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 03021e428f23..09f575ba5bb2 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -199,7 +199,7 @@ rec {
 
   /* Add attributes to each output of a derivation without changing
      the derivation itself and check a given condition when evaluating. */
-  extendDerivation' = { conditionDrvPath, conditionOutPath }: passthru: drv:
+  extendDerivation' = { conditionDrvPath, conditionOutPath, ... }@args: passthru: drv:
     let
       outputs = drv.outputs or [ "out" ];
 
@@ -213,6 +213,7 @@ rec {
             outputSpecified = true;
             drvPath = assert conditionDrvPath; drv.${outputName}.drvPath;
             outPath = assert conditionOutPath; drv.${outputName}.outPath;
+            __toString = _: assert args.conditionDrvPath; drv.${drv.outputName}.outPath;
           };
         };
 
@@ -220,6 +221,7 @@ rec {
     in commonAttrs // {
       drvPath = assert conditionDrvPath; drv.drvPath;
       outPath = assert conditionOutPath; drv.outPath;
+      __toString = _: assert args.conditionDrvPath; drv.outPath;
     };
 
   /* extendDerivation' with the same condition for both outPath and drvPath */
