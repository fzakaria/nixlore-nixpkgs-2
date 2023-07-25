From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] haskell.packages.ghc96.warp: remove override to 3.3.28
Date: Tue, 25 Jul 2023 06:28:01 +0000
Message-ID: <245326.patch.832b2cdbefe7@nixpkgs.nixlore.dev>
In-Reply-To: <245326@nixpkgs.nixlore.dev>
References: <245326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245326/commits/832b2cdbefe78088a2e1c208706aec4a1ba82920
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Versions of warp >=3.3.26 have the crypton-x509 dependency (forked
from x509), which pulls in cascading breakage.
---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 6fb71fcf55d6..645f15c79397 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -252,9 +252,6 @@ self: super: {
     })];
   }) super.ConfigFile;
 
-  # Use newer version of warp with has the openFd signature change for
-  # compatibility with unix>=2.8.0.
-  warp = self.warp_3_3_28;
   # The curl executable is required for withApplication tests.
   warp_3_3_28 = addTestToolDepend pkgs.curl super.warp_3_3_28;
 }
