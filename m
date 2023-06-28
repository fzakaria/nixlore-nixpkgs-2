From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] haskell.packages.{ghc88,ghc810}.base-compat-batteries: loosen OneTuple bound
Date: Wed, 28 Jun 2023 17:49:06 +0000
Message-ID: <240387.patch.54ebdad42dd5@nixpkgs.nixlore.dev>
In-Reply-To: <240387@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387/commits/54ebdad42dd5861538de31319206fcef78ec9df5
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loosening the bound seems easier than downgrading OneTuple in these package sets.
See also the linked issue.
---
 .../haskell-modules/configuration-ghc-8.10.x.nix          | 8 +++++++-
 .../haskell-modules/configuration-ghc-8.8.x.nix           | 8 +++++++-
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index d4d18fd327cf..0a5e323fe3fb 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -55,7 +55,13 @@ self: super: {
   system-cxx-std-lib = null;
 
   # Additionally depends on OneTuple for GHC < 9.0
-  base-compat-batteries = addBuildDepend self.OneTuple super.base-compat-batteries;
+  # https://github.com/haskell-compat/base-compat/issues/91
+  base-compat-batteries = addBuildDepend self.OneTuple (overrideCabal (drv: {
+    postPatch = ''
+      ${drv.postPatch or ""}
+      sed -i 's/OneTuple >= 0.3 && < 0.4/OneTuple/' *.cabal
+    '';
+  }) super.base-compat-batteries);
 
   # For GHC < 9.4, some packages need data-array-byte as an extra dependency
   primitive = addBuildDepends [ self.data-array-byte ] super.primitive;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
index ad9b8e5a1d11..f899f26562f9 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
@@ -61,7 +61,13 @@ self: super: {
   cabal2spec = super.cabal2spec.override { Cabal = self.Cabal_3_2_1_0; };
 
   # Additionally depends on OneTuple for GHC < 9.0
-  base-compat-batteries = addBuildDepend self.OneTuple super.base-compat-batteries;
+  # https://github.com/haskell-compat/base-compat/issues/91
+  base-compat-batteries = addBuildDepend self.OneTuple (overrideCabal (drv: {
+    postPatch = ''
+      ${drv.postPatch or ""}
+      sed -i 's/OneTuple >= 0.3 && < 0.4/OneTuple/' *.cabal
+    '';
+  }) super.base-compat-batteries);
 
   # For GHC < 9.4, some packages need data-array-byte as an extra dependency
   primitive = addBuildDepends [ self.data-array-byte ] super.primitive;
