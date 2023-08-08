From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.{webkit2gtk3-javascriptscore,gi-webkit2}: Populate pkg-config based on metadata
Date: Tue, 08 Aug 2023 13:20:09 +0000
Message-ID: <247941.patch.c9ac4ccecbc5@nixpkgs.nixlore.dev>
In-Reply-To: <247941@nixpkgs.nixlore.dev>
References: <247941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247941/commits/c9ac4ccecbc56ed58a01192462c1d232050bc0c8
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index ec4fd44237f7..22608fd6985b 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1314,7 +1314,10 @@ self: super: builtins.intersectAttrs super {
   sydtest = dontCheck super.sydtest;
 
   # Prevent argv limit being exceeded when invoking $CC.
-  gi-javascriptcore = overrideCabal {
+  inherit (lib.mapAttrs (_: overrideCabal {
     __onlyPropagateKnownPkgConfigModules = true;
-  } super.gi-javascriptcore;
+    }) super)
+      gi-javascriptcore
+      webkit2gtk3-javascriptcore
+      gi-webkit2;
 }
