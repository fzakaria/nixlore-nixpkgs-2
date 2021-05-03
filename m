From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/87] haskellPackages.arbtt: pass Foundation on darwin
Date: Mon, 03 May 2021 21:39:53 +0000
Message-ID: <121627.patch.da347ae2512d@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/da347ae2512d593e44541985697ab9c1fc9a1281
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 1a2c1d0f60b9..91cfafcb9430 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -863,4 +863,10 @@ self: super: builtins.intersectAttrs super {
     (lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
       objc = pkgs.darwin.libojc;
     });
+
+  arbtt = overrideCabal super.arbtt (drv: {
+    librarySystemDepends = lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
+      pkgs.darwin.apple_sdk.frameworks.Foundation
+    ] ++ (drv.librarySystemDepends or [])
+  });
 }
