From: "Tristan Cacqueray" <tdecacqu@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc96.hedgehog: distribute v1.2
Date: Sat, 22 Apr 2023 16:15:34 +0000
Message-ID: <227645.patch.216f0b7c2986@nixpkgs.nixlore.dev>
In-Reply-To: <227645@nixpkgs.nixlore.dev>
References: <227645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227645/commits/216f0b7c2986b5ec4f54c6a91921b28902fb25b6
X-GitHub-Login: TristanCacqueray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index f262f324c030..2ba8f2e0ae86 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -75,6 +75,11 @@ self: super: {
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_6_1_20230312;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_6_0_0;
 
+  # allows mtl, template-haskell, text and transformers
+  hedgehog = doDistribute self.hedgehog_1_2;
+  # allows base >= 4.18
+  tasty-hedgehog = doDistribute self.tasty-hedgehog_1_4_0_1;
+
   #
   # Too strict bounds without upstream fix
   #
