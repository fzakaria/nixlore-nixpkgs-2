From: "thielema" <git@henning-thielemann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.med-module: reactive examples
Date: Mon, 05 Jun 2023 07:32:04 +0000
Message-ID: <236047.patch.3435e2b84f09@nixpkgs.nixlore.dev>
In-Reply-To: <236047@nixpkgs.nixlore.dev>
References: <236047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236047/commits/3435e2b84f0958fa664d0b6dcad38e79fcdcb347
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reactivate examples of med-module
replaced dependency on hps by HPDF which is contained in Stackage-LTS
---
 .../haskell-modules/configuration-nix.nix         | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 8bdc57955dd4..641e72877569 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -141,8 +141,19 @@ builtins.intersectAttrs super {
       ];
     }) super.audacity
   );
-  # 2023-04-27: Deactivating examples for now because they cause a non-trivial build failure.
-  # med-module = enableCabalFlag "buildExamples" super.med-module;
+
+  med-module = enableCabalFlag "buildExamples" (
+    overrideCabal (drv: {
+      executableHaskellDepends = [
+        self.HPDF
+        self.filepath
+        self.non-empty
+        self.optparse-applicative
+        self.shell-utility
+      ];
+    }) super.med-module
+  );
+
   spreadsheet = enableCabalFlag "buildExamples" (
     overrideCabal (drv: {
       executableHaskellDepends = [
