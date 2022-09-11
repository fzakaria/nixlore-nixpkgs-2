From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] elm2nix: drop now released patches
Date: Sun, 11 Sep 2022 03:58:08 +0000
Message-ID: <190744.patch.0826d4508798@nixpkgs.nixlore.dev>
In-Reply-To: <190744@nixpkgs.nixlore.dev>
References: <190744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190744/commits/0826d4508798e7a86c62c1bf901fb926ff06ba69
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix      | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5087ffe6e1e4..2af3f162cc0c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2453,21 +2453,6 @@ self: super: {
   # Bounds too strict on base and ghc-prim: https://github.com/tibbe/ekg-core/pull/43 (merged); waiting on hackage release
   ekg-core  = assert super.ekg-core.version == "0.1.1.7"; doJailbreak super.ekg-core;
 
-  elm2nix = appendPatches [
-      # unreleased, prereq for aeson-2 patch
-      (fetchpatch {
-        name = "elm2nix-pull-44.patch";
-        url = "https://patch-diff.githubusercontent.com/raw/cachix/elm2nix/pull/44.patch";
-        sha256 = "sha256-d6Ra3mIVKCA/5pEavsPi2TdN0qcRwU3gc634oWdYZq8=";
-      })
-      # https://github.com/cachix/elm2nix/issues/46#issuecomment-1056236009
-      (fetchpatch {
-        name = "elm2nix-aeson-2.patch";
-        url = "https://github.com/cachix/elm2nix/commit/1a35f07ad5d63085ffd7e5634355412e1112c4e9.patch";
-        sha256 = "sha256-HAwMvOyp2IdPyjwt+aKYogMqg5NZYlu897UqJy59eFc=";
-      })
-     ] super.elm2nix;
-
   # https://github.com/Synthetica9/nix-linter/issues/65
   nix-linter = super.nix-linter.overrideScope (self: super: {
     aeson = self.aeson_1_5_6_0;
