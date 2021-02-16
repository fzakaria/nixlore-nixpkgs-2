From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.hadolint: add comment explaining override
Date: Tue, 16 Feb 2021 09:51:20 +0000
Message-ID: <113287.patch.2d33a57799bb@nixpkgs.nixlore.dev>
In-Reply-To: <113287@nixpkgs.nixlore.dev>
References: <113287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113287/commits/2d33a57799bb17c34475aa28ce978783b939b214
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index cc212814b4a0..21aa86ee5a4f 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -809,5 +809,7 @@ self: super: builtins.intersectAttrs super {
   # tests depend on a specific version of solc
   hevm = dontCheck (doJailbreak super.hevm);
 
+  # hadolint enables static linking by default in the cabal file, so we have to explicitly disable it.
+  # https://github.com/hadolint/hadolint/commit/e1305042c62d52c2af4d77cdce5d62f6a0a3ce7b
   hadolint = disableCabalFlag super.hadolint "static";
 }
