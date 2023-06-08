From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskellPackages.hledger_1_30_1: install man and info pages
Date: Thu, 08 Jun 2023 15:16:56 +0000
Message-ID: <236682.patch.0516ae1c43ff@nixpkgs.nixlore.dev>
In-Reply-To: <236682@nixpkgs.nixlore.dev>
References: <236682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236682/commits/0516ae1c43ffcf9a67c6b16dd703b60a1132d80f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 pkgs/development/haskell-modules/configuration-nix.nix    | 6 ++++++
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c16fba525c72..aa40f5e0f62e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1047,10 +1047,6 @@ self: super: {
   # jailbreak tasty < 1.2 until servant-docs > 0.11.3 is on hackage.
   snap-templates = doJailbreak super.snap-templates; # https://github.com/snapframework/snap-templates/issues/22
 
-  hledger_1_30_1 = doDistribute (super.hledger_1_30_1.override {
-    hledger-lib = self.hledger-lib_1_30;
-  });
-
   # https://github.com/haskell-hvr/resolv/pull/6
   resolv_0_1_1_2 = dontCheck super.resolv_0_1_1_2;
 
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index c42a470bb1ad..5c737a8d2711 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -245,10 +245,16 @@ self: super: builtins.intersectAttrs super {
       hledger = installHledgerManPages super.hledger;
       hledger-web = installHledgerManPages (hledgerWebTestFix super.hledger-web);
       hledger-ui = installHledgerManPages super.hledger-ui;
+
+      hledger_1_30_1 = installHledgerManPages
+        (doDistribute (super.hledger_1_30_1.override {
+          hledger-lib = self.hledger-lib_1_30;
+        }));
     }
   ) hledger
     hledger-web
     hledger-ui
+    hledger_1_30_1
     ;
 
   cufft = overrideCabal (drv: {
