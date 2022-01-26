From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskellPackages: fix evaluation
Date: Wed, 26 Jan 2022 16:02:47 +0000
Message-ID: <156870.patch.5a7a5ab1b2f4@nixpkgs.nixlore.dev>
In-Reply-To: <156870@nixpkgs.nixlore.dev>
References: <156870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156870/commits/5a7a5ab1b2f4003ad4e774d516f2a7fbaf2d84c5
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mesos was removed from nixpkgs and should not be used
---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index e6b2ff48c945..0208ce887710 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -140,7 +140,7 @@ self: super: builtins.intersectAttrs super {
 
   hs-mesos = overrideCabal (drv: {
     # Pass _only_ mesos; the correct protobuf is propagated.
-    extraLibraries = [ pkgs.mesos ];
+    # extraLibraries = [ pkgs.mesos ]; # mesos is no longer in nixpkgs
     preConfigure = "sed -i -e /extra-lib-dirs/d -e 's|, /usr/include, /usr/local/include/mesos||' hs-mesos.cabal";
   }) super.hs-mesos;
 
