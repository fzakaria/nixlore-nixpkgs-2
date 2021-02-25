From: "Vladimir Ciobanu" <admin@cvlad.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix cabal
Date: Thu, 25 Feb 2021 11:20:20 +0000
Message-ID: <114344.patch.8ae35c2a3b1e@nixpkgs.nixlore.dev>
In-Reply-To: <114344@nixpkgs.nixlore.dev>
References: <114344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114344/commits/8ae35c2a3b1e21fe47a4be3f5498ff9648c58120
X-GitHub-Login: eviefp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index 60d3f4232464..889920987106 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -45,7 +45,7 @@ self: super: {
   # The proper 3.2.0.0 release does not compile with ghc-8.10.1, so we take the
   # hitherto unreleased next version from the '3.2' branch of the upstream git
   # repository for the time being.
-  cabal-install = assert super.cabal-install.version == "3.2.0.0";
+  cabal-install = assert super.cabal-install.version == "3.4.0.0";
                   overrideCabal super.cabal-install (drv: {
     postUnpack = "sourceRoot+=/cabal-install; echo source root reset to $sourceRoot";
     version = "3.2.0.0-git";
