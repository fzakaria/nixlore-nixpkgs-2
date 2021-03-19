From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/60] haskellPackages.crypto-sodium: unbreak
Date: Fri, 19 Mar 2021 20:30:18 +0000
Message-ID: <116965.patch.1ac9a4ea737a@nixpkgs.nixlore.dev>
In-Reply-To: <116965@nixpkgs.nixlore.dev>
References: <116965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116965/commits/1ac9a4ea737a90a0c227f6cba7032ada6dcbf5dd
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 18dbafe100de..7c99d92693b2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1771,4 +1771,8 @@ self: super: {
   # https://github.com/centromere/blake2/issues/6
   blake2 = dontCheck super.blake2;
 
+  # Test suite doesn't support base16-bytestring >= 1.0
+  # https://github.com/serokell/haskell-crypto/issues/25
+  crypto-sodium = dontCheck super.crypto-sodium;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
