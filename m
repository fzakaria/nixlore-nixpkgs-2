From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/38] haskellPackages.purescript-{c,a}st: broken for GHC >= 9.0
Date: Sun, 29 May 2022 17:14:55 +0000
Message-ID: <175328.patch.ad720c33b516@nixpkgs.nixlore.dev>
In-Reply-To: <175328@nixpkgs.nixlore.dev>
References: <175328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175328/commits/ad720c33b51641debcb7a2d8a98d8af8d03de5c2
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix         | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c6a4ae66a627..f707979b323b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2629,9 +2629,15 @@ in {
         (if lib.versionAtLeast self.ghc.version "9.0" then markBroken else lib.id)
       ];
 
-  purescript-cst = super.purescript-cst.overrideScope purescriptOverlay;
-
-  purescript-ast = super.purescript-ast.overrideScope purescriptOverlay;
+  purescript-cst = overrideCabal (_: {
+    # Doesn't support GHC >= 9.0, see purescript
+    broken = lib.versionAtLeast self.ghc.version "9.0";
+  }) (super.purescript-cst.overrideScope purescriptOverlay);
+
+  purescript-ast = overrideCabal (_: {
+    # Doesn't support GHC >= 9.0, see purescript
+    broken = lib.versionAtLeast self.ghc.version "9.0";
+  }) (super.purescript-ast.overrideScope purescriptOverlay);
 
   purenix = super.purenix.overrideScope purescriptOverlay;
 })
