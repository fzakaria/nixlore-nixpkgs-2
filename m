From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hls-ghcide: Fix hydra-build
Date: Sun, 16 Aug 2020 18:38:25 +0000
Message-ID: <95611.patch.c2923311e4cd@nixpkgs.nixlore.dev>
In-Reply-To: <95611@nixpkgs.nixlore.dev>
References: <95611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95611/commits/c2923311e4cd0d8e515b0ebe990694f4d4271869
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rearrange the scope override of the haskell-language-server in a way
that intermediate packages don‘t cause build fails on hydra.
---
 .../haskell-modules/configuration-common.nix  | 39 ++++++++++---------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b49a8122c6f9..30053675fcaa 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1323,23 +1323,6 @@ self: super: {
   # https://github.com/ennocramer/monad-dijkstra/issues/4
   monad-dijkstra = dontCheck (doJailbreak super.monad-dijkstra);
 
-  fourmolu = super.fourmolu.overrideScope (self: super: {
-    aeson = dontCheck self.aeson_1_5_2_0;
-  });
-  # Tests disabled because they access /home
-  haskell-language-server = (dontCheck super.haskell-language-server).overrideScope (self: super: {
-    # haskell-language-server uses its own fork of ghcide
-    # Test disabled: it seems to freeze (is it just that it takes a long time ?)
-    ghcide = dontCheck super.hls-ghcide;
-    # we are faster than stack here
-    hie-bios = dontCheck self.hie-bios_0_6_2;
-    lsp-test = dontCheck self.lsp-test_0_11_0_4;
-    # fourmolu can‘t compile with an older aeson
-    aeson = dontCheck super.aeson_1_5_2_0;
-    # brittany has an aeson upper bound of 1.5
-    brittany = doJailbreak super.brittany;
-  });
-
   # https://github.com/kowainik/policeman/issues/57
   policeman = doJailbreak super.policeman;
 
@@ -1450,4 +1433,24 @@ self: super: {
   # https://github.com/bos/statistics/issues/170
   statistics = dontCheck super.statistics;
 
-} // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
+  # INSERT NEW OVERRIDES ABOVE THIS LINE
+
+} // (let
+  hlsScopeOverride = self: super: {
+    # haskell-language-server uses its own fork of ghcide
+    # Test disabled: it seems to freeze (is it just that it takes a long time ?)
+    ghcide = dontCheck self.hls-ghcide;
+    # we are faster than stack here
+    hie-bios = dontCheck self.hie-bios_0_6_2;
+    lsp-test = dontCheck self.lsp-test_0_11_0_4;
+    # fourmolu can‘t compile with an older aeson
+    aeson = dontCheck super.aeson_1_5_2_0;
+    # brittany has an aeson upper bound of 1.5
+    brittany = doJailbreak super.brittany;
+  };
+in {
+  haskell-language-server = dontCheck (super.haskell-language-server.overrideScope hlsScopeOverride);
+  hls-ghcide = dontCheck (super.hls-ghcide.overrideScope hlsScopeOverride);
+  fourmolu = super.fourmolu.overrideScope hlsScopeOverride;
+}
+)  // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
