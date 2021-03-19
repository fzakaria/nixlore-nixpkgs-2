From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/60] haskellPackages.blake2: unbreak
Date: Fri, 19 Mar 2021 20:30:17 +0000
Message-ID: <116965.patch.111fb840af6e@nixpkgs.nixlore.dev>
In-Reply-To: <116965@nixpkgs.nixlore.dev>
References: <116965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116965/commits/111fb840af6e2ca1c2c19fdf435efd56bb58e2e4
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 62aa9738e9f1..18dbafe100de 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1767,4 +1767,8 @@ self: super: {
   # Can likely be removed next week (2021-04-09) when 1.1.1.1 is released.
   fused-effects = doJailbreak super.fused-effects;
 
+  # Test suite doesn't support base16-bytestring >= 1.0
+  # https://github.com/centromere/blake2/issues/6
+  blake2 = dontCheck super.blake2;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
