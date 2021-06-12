From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/33] Revert "haskellPackages.gtk2hs-buildtools: attempt to fix build on aarch64"
Date: Sat, 12 Jun 2021 17:49:41 +0000
Message-ID: <126693.patch.d5f067260d90@nixpkgs.nixlore.dev>
In-Reply-To: <126693@nixpkgs.nixlore.dev>
References: <126693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126693/commits/d5f067260d90a73cb4e96d392c5337b6ba8e70b2
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 38c4256a9635d37ed297e43ade8e6f5ef42893d1.

The attempt failed, gtk2hs-buildtools still fails with the same linker error.
---
 pkgs/development/haskell-modules/configuration-arm.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index a8054c5861e0..b9f868b04ca5 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -37,10 +37,6 @@ self: super: {
   # Similar to https://ghc.haskell.org/trac/ghc/ticket/13062
   happy = dontCheck super.happy;
 
-  # Disable GClosure based signals implementation on aarch64 as it causes linker issues
-  # https://github.com/gtk2hs/gtk2hs/issues/305
-  gtk2hs-buildtools = appendConfigureFlag super.gtk2hs-buildtools "-f-ClosureSignals";
-
 } // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch64 {
   # AARCH64-SPECIFIC OVERRIDES
 
