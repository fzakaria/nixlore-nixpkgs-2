From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] haskellPackages.hledger-web_1_30: use matching dependency versions
Date: Thu, 08 Jun 2023 15:16:57 +0000
Message-ID: <236682.patch.29407075d952@nixpkgs.nixlore.dev>
In-Reply-To: <236682@nixpkgs.nixlore.dev>
References: <236682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236682/commits/29407075d95242045428bb1656212663075204f6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hledger-ui is left out for the moment since it is trickier to get to work.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 5c737a8d2711..9624b28e1159 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -250,11 +250,17 @@ self: super: builtins.intersectAttrs super {
         (doDistribute (super.hledger_1_30_1.override {
           hledger-lib = self.hledger-lib_1_30;
         }));
+      hledger-web_1_30 = installHledgerManPages (hledgerWebTestFix
+        (doDistribute (super.hledger-web_1_30.override {
+          hledger = self.hledger_1_30_1;
+          hledger-lib = self.hledger-lib_1_30;
+        })));
     }
   ) hledger
     hledger-web
     hledger-ui
     hledger_1_30_1
+    hledger-web_1_30
     ;
 
   cufft = overrideCabal (drv: {
