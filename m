From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.hadolint: fix build by disabling static linking
Date: Tue, 16 Feb 2021 09:51:19 +0000
Message-ID: <113287.patch.048442e7ef2c@nixpkgs.nixlore.dev>
In-Reply-To: <113287@nixpkgs.nixlore.dev>
References: <113287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113287/commits/048442e7ef2cb9a77a79f1c022592f8a63e89363
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `static` flag was enabled by default for 1.22.1:

  https://github.com/hadolint/hadolint/commit/e1305042c62d52c2af4d77cdce5d62f6a0a3ce7b#diff-e0ee4e21f8811c1171864cc68ea4005347b1b0ca70626026f251bf4111c2aa6e

We need to disable it in nixpkgs.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 873881bd7577..cc212814b4a0 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -808,4 +808,6 @@ self: super: builtins.intersectAttrs super {
 
   # tests depend on a specific version of solc
   hevm = dontCheck (doJailbreak super.hevm);
+
+  hadolint = disableCabalFlag super.hadolint "static";
 }
