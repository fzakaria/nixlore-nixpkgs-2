From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.nix-derivation: jailbreak for QuickCheck
Date: Sat, 02 Jan 2021 02:54:31 +0000
Message-ID: <108189.patch.3b18d77302f3@nixpkgs.nixlore.dev>
In-Reply-To: <108189@nixpkgs.nixlore.dev>
References: <108189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108189/commits/3b18d77302f36ff1e48e7bcfea6083aaa3bbd5c5
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 65f4c4db58ce..04ac84ad8dd9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1538,4 +1538,8 @@ self: super: {
   # https://github.com/haskell/attoparsec/pull/168
   attoparsec = doJailbreak super.attoparsec;
 
+  # Break out of overspecified constraint on QuickCheck.
+  # https://github.com/Gabriel439/Haskell-Nix-Derivation-Library/pull/10
+  nix-derivation = doJailbreak super.nix-derivation;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
