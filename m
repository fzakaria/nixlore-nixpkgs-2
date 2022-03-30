From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] haskellPackages.mmark: Use stackage-provided version
Date: Wed, 30 Mar 2022 19:35:48 +0000
Message-ID: <166460.patch.9d270f0381bd@nixpkgs.nixlore.dev>
In-Reply-To: <166460@nixpkgs.nixlore.dev>
References: <166460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166460/commits/9d270f0381bd02abaf6b69492d283faee8df66f8
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes an evaluation error as the versioned attr is missing now.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index dfa47f2a82c5..f5e386fba543 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2584,9 +2584,6 @@ self: super: {
       })
      ] super.elm2nix;
 
-  # Fixes test suite with modern-uri 0.3.4.3, waiting for Stackage LTS to follow suit
-  mmark = doDistribute self.mmark_0_0_7_5;
-
   # https://github.com/Synthetica9/nix-linter/issues/65
   nix-linter = super.nix-linter.overrideScope (self: super: {
     aeson = self.aeson_1_5_6_0;
