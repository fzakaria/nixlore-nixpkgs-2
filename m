From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/93] haskellPackages.lsp_2_1_0_0: allow building individually
Date: Thu, 17 Aug 2023 09:01:38 +0000
Message-ID: <249708.patch.dba9d4e33a2d@nixpkgs.nixlore.dev>
In-Reply-To: <249708@nixpkgs.nixlore.dev>
References: <249708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249708/commits/dba9d4e33a2dd73d052aee9f71f494b086d43647
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c0096b0b6aae..d4ad7e64fd23 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2529,9 +2529,13 @@ self: super: {
   lucid-htmx = doJailbreak super.lucid-htmx;
 
   # Needs lsp >= 2.1
-  futhark = super.futhark.overrideScope (fself: _: {
-    lsp = fself.lsp_2_1_0_0;
-    lsp-types = fself.lsp-types_2_0_1_1;
+  futhark = super.futhark.override {
+    lsp = self.lsp_2_1_0_0;
+  };
+
+  # Provide matching lsp-types version
+  lsp_2_1_0_0 = doDistribute (super.lsp_2_1_0_0.override {
+    lsp-types = self.lsp-types_2_0_1_1;
   });
 
   # Too strict bounds on hspec
