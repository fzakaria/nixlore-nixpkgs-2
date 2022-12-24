From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] haskell.packages.ghc88.ghc-api-compat: mark unbroken
Date: Sat, 24 Dec 2022 10:20:10 +0000
Message-ID: <207542.patch.1a668e4b4e65@nixpkgs.nixlore.dev>
In-Reply-To: <207542@nixpkgs.nixlore.dev>
References: <207542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207542/commits/1a668e4b4e65479e09ce5ebe16431a94114ca627
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
index fc05da903bd9..0b1ad1601b30 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
@@ -133,7 +133,7 @@ self: super: {
   # vector 0.12.2 indroduced doctest checks that don‘t work on older compilers
   vector = dontCheck super.vector;
 
-  ghc-api-compat = doDistribute super.ghc-api-compat_8_6;
+  ghc-api-compat = doDistribute (markUnbroken super.ghc-api-compat_8_6);
 
   mime-string = disableOptimization super.mime-string;
 
