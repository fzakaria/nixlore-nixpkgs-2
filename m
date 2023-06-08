From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] haskellPackages.hledger*: move overrides to configuration-nix.nix
Date: Thu, 08 Jun 2023 15:16:54 +0000
Message-ID: <236682.patch.832ad9b5f9b4@nixpkgs.nixlore.dev>
In-Reply-To: <236682@nixpkgs.nixlore.dev>
References: <236682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236682/commits/832ad9b5f9b4518176f468fdc0157561b8d6ee67
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 36 ------------------
 .../haskell-modules/configuration-nix.nix     | 37 +++++++++++++++++++
 2 files changed, 37 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 78cea6cb0c63..c16fba525c72 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1047,42 +1047,6 @@ self: super: {
   # jailbreak tasty < 1.2 until servant-docs > 0.11.3 is on hackage.
   snap-templates = doJailbreak super.snap-templates; # https://github.com/snapframework/snap-templates/issues/22
 
-  inherit (
-    let
-      # Copy hledger man pages from the source traball into the proper place.
-      # It always contains the relevant man page(s) at the top level. For
-      # hledger it additionally has all the other man pages in embeddedfiles/
-      # which we ignore.
-      installHledgerManPages = overrideCabal (drv: {
-        postInstall = ''
-          for i in $(seq 1 9); do
-            for j in *.$i; do
-              mkdir -p $out/share/man/man$i
-              cp -v $j $out/share/man/man$i/
-            done
-          done
-          mkdir -p $out/share/info
-          cp -v *.info* $out/share/info/
-        '';
-      });
-
-      hledgerWebTestFix = overrideCabal (drv: {
-        preCheck = ''
-          ${drv.preCheck or ""}
-          export HOME="$(mktemp -d)"
-        '';
-      });
-    in
-    {
-      hledger = installHledgerManPages super.hledger;
-      hledger-web = installHledgerManPages (hledgerWebTestFix super.hledger-web);
-      hledger-ui = installHledgerManPages super.hledger-ui;
-    }
-  ) hledger
-    hledger-web
-    hledger-ui
-    ;
-
   hledger_1_30_1 = doDistribute (super.hledger_1_30_1.override {
     hledger-lib = self.hledger-lib_1_30;
   });
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index d02beb6bad6d..8581b8187b66 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -214,6 +214,43 @@ self: super: builtins.intersectAttrs super {
     '';
   }) super.nvvm;
 
+  # hledger* overrides
+  inherit (
+    let
+      # Copy hledger man pages from the source tarball into the proper place.
+      # It always contains the relevant man page(s) at the top level. For
+      # hledger it additionally has all the other man pages in embeddedfiles/
+      # which we ignore.
+      installHledgerManPages = overrideCabal (drv: {
+        postInstall = ''
+          for i in $(seq 1 9); do
+            for j in *.$i; do
+              mkdir -p $out/share/man/man$i
+              cp -v $j $out/share/man/man$i/
+            done
+          done
+          mkdir -p $out/share/info
+          cp -v *.info* $out/share/info/
+        '';
+      });
+
+      hledgerWebTestFix = overrideCabal (drv: {
+        preCheck = ''
+          ${drv.preCheck or ""}
+          export HOME="$(mktemp -d)"
+        '';
+      });
+    in
+    {
+      hledger = installHledgerManPages super.hledger;
+      hledger-web = installHledgerManPages (hledgerWebTestFix super.hledger-web);
+      hledger-ui = installHledgerManPages super.hledger-ui;
+    }
+  ) hledger
+    hledger-web
+    hledger-ui
+    ;
+
   cufft = overrideCabal (drv: {
     preConfigure = ''
       export CUDA_PATH=${pkgs.cudatoolkit}
