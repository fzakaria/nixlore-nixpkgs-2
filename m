From: "Aycan Irican" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guid: fix compilation of Setup.hs and disable tests
Date: Sun, 24 May 2020 06:48:02 +0000
Message-ID: <88754.patch.74a6889e3723@nixpkgs.nixlore.dev>
In-Reply-To: <88754@nixpkgs.nixlore.dev>
References: <88754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88754/commits/74a6889e37236f0efad418da1db424ebae418e76
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guid: fix compilation of Setup.hs and disable tests

Add more docs

Remove guid from broken-packages
---
 .../haskell-modules/configuration-hackage2nix.yaml        | 1 -
 pkgs/development/haskell-modules/configuration-nix.nix    | 8 ++++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 7ce6eff9acc3..5d18e1b8087c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5310,7 +5310,6 @@ broken-packages:
   - gtksourceview3
   - guarded-rewriting
   - guess-combinator
-  - guid
   - GuiHaskell
   - GuiTV
   - gulcii
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 2487ea8b07a9..5bf21e1d1d0a 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -761,4 +761,12 @@ self: super: builtins.intersectAttrs super {
   rebase_1_6_1 = super.rebase_1_6_1.override {
     selective = super.selective_0_4_1;
   };
+
+  # Fix compilation of Setup.hs by removing the module declaration.
+  # See: https://github.com/tippenein/guid/issues/1
+  guid = overrideCabal (super.guid) (drv: {
+    prePatch = "sed -i '1d' Setup.hs"; # 1st line is module declaration, remove it
+    doCheck = false;
+  });
+
 }
