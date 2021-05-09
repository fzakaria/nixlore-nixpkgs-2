From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] haskellPackages.large-hashable: Dontdistribute on arm
Date: Sun, 09 May 2021 01:43:03 +0000
Message-ID: <122286.patch.f56456542495@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286/commits/f564565424951e703c4893fb214e6f0edfd60dfd
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-arm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index 233d962d3653..b783b466ec78 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -67,7 +67,7 @@ self: super: {
   half = dontCheck super.half;
 
   # https://github.com/factisresearch/large-hashable/issues/17
-  large-hashable = markBroken super.large-hashable;
+  large-hashable = markBroken (dontDistribute super.large-hashable);
 
 } // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch32 {
   # AARCH32-SPECIFIC OVERRIDES
