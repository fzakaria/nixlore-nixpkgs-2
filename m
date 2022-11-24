From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.haskell-language-server: add missing dep
Date: Thu, 24 Nov 2022 13:19:57 +0000
Message-ID: <202676.patch.18cc7ebcce47@nixpkgs.nixlore.dev>
In-Reply-To: <202676@nixpkgs.nixlore.dev>
References: <202676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202676/commits/18cc7ebcce4792f9dcfa334141e0625a7288d524
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed because hackage2nix doesn't know we want to disable the
`auto` flag, so it adds the wrong dependencies.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 849f88a1e019..b0905409e78e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1611,7 +1611,7 @@ self: super: {
   });
 
   # For -f-auto see cabal.project in haskell-language-server.
-  ghc-lib-parser-ex = disableCabalFlag "auto" super.ghc-lib-parser-ex;
+  ghc-lib-parser-ex = addBuildDepend self.ghc-lib-parser (disableCabalFlag "auto" super.ghc-lib-parser-ex);
 
   # 2021-05-08: Tests fail: https://github.com/haskell/haskell-language-server/issues/1809
   hls-eval-plugin = dontCheck super.hls-eval-plugin;
