From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/87] haskellPackages.FractalArt: pass objc on darwin
Date: Mon, 03 May 2021 21:39:52 +0000
Message-ID: <121627.patch.6b1ec5695f97@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/6b1ec5695f979879ee3bb9a9aad90cc8cfbc140b
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index b6bfb78771d7..1a2c1d0f60b9 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -857,4 +857,10 @@ self: super: builtins.intersectAttrs super {
         install -D man/pnbackup.1 $out/share/man/man1/pnbackup.1
       '' + (drv.postInstall or "");
     });
+
+  # TODO(@sternenseemann): can we determine this statically in cabal2nix?
+  FractalArt = super.FractalArt.override
+    (lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
+      objc = pkgs.darwin.libojc;
+    });
 }
