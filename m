From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/87] haskellPackages: fix eval of darwin specific overrides
Date: Mon, 03 May 2021 21:39:54 +0000
Message-ID: <121627.patch.a51a542d605b@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/a51a542d605ba3dc9daa4af25834f529d0dd8c00
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-nix.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 91cfafcb9430..e7c8b74afea8 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -858,15 +858,15 @@ self: super: builtins.intersectAttrs super {
       '' + (drv.postInstall or "");
     });
 
-  # TODO(@sternenseemann): can we determine this statically in cabal2nix?
-  FractalArt = super.FractalArt.override
-    (lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
-      objc = pkgs.darwin.libojc;
-    });
+  FractalArt = overrideCabal super.FractalArt (drv: {
+    librarySystemDepends = pkgs.lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
+      pkgs.darwin.libobjc
+    ] ++ (drv.librarySystemDepends or []);
+  });
 
   arbtt = overrideCabal super.arbtt (drv: {
-    librarySystemDepends = lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
+    librarySystemDepends = pkgs.lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
       pkgs.darwin.apple_sdk.frameworks.Foundation
-    ] ++ (drv.librarySystemDepends or [])
+    ] ++ (drv.librarySystemDepends or []);
   });
 }
