From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/33] haskell.packages.ghc901.profunctors: fix eval error
Date: Sat, 12 Jun 2021 17:49:39 +0000
Message-ID: <126693.patch.cea929ddd010@nixpkgs.nixlore.dev>
In-Reply-To: <126693@nixpkgs.nixlore.dev>
References: <126693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126693/commits/cea929ddd01064a387bead6c9ebcfb8dfbe047c2
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stackage has updated profunctors to 5.6.2, so the override is
unnecessary.
---
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index 640cdec1cea3..cfef0f14ea81 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -95,9 +95,6 @@ self: super: {
   # The test suite seems pretty broken.
   base64-bytestring = dontCheck super.base64-bytestring;
 
-  # 5.6 introduced support for GHC 9.0.x, but hasn't landed in stackage yet
-  profunctors = super.profunctors_5_6_2;
-
   # 5 introduced support for GHC 9.0.x, but hasn't landed in stackage yet
   lens = super.lens_5_0_1;
 
