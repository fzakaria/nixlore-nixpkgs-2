From: "Tristan Cacqueray" <tdecacqu@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc96.newtype-generics: relax base bound
Date: Sat, 22 Apr 2023 14:17:25 +0000
Message-ID: <227621.patch.09de6885112e@nixpkgs.nixlore.dev>
In-Reply-To: <227621@nixpkgs.nixlore.dev>
References: <227621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227621/commits/09de6885112ec46a451ee0782ec94fa0b760bea0
X-GitHub-Login: TristanCacqueray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index c7e7ce62219c..743510d81987 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -93,6 +93,9 @@ self: super: {
   # Forbids base >= 4.18
   lukko = doJailbreak super.lukko;
 
+  # Forbids base >= 4.18, fix proposed: https://github.com/sjakobi/newtype-generics/pull/25
+  newtype-generics = assert !(self ? newtype-generics_0_6_2); doJailbreak super.newtype-generics;
+
   #
   # Too strict bounds, waiting on Hackage release in nixpkgs
   #
