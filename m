From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskell.packages.ghc96.monad-par: tweak override
Date: Wed, 26 Jul 2023 05:54:36 +0000
Message-ID: <245491.patch.2b014fd05a1d@nixpkgs.nixlore.dev>
In-Reply-To: <245491@nixpkgs.nixlore.dev>
References: <245491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245491/commits/2b014fd05a1d1f5df63c7a928a2d889303332de0
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index d07eabcb8d24..e816ae1e7a27 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -135,14 +135,14 @@ self: super: {
   }) (doJailbreak super.language-haskell-extract);
 
   # Patch for support of mtl-2.3
-  monad-par = appendPatches [
+  monad-par = appendPatch
     (pkgs.fetchpatch {
       name = "monad-par-mtl-2.3.patch";
       url = "https://github.com/simonmar/monad-par/pull/75/commits/ce53f6c1f8246224bfe0223f4aa3d077b7b6cc6c.patch";
       sha256 = "1jxkl3b3lkjhk83f5q220nmjxbkmni0jswivdw4wfbzp571djrlx";
       stripLen = 1;
     })
-  ] (doJailbreak super.monad-par);
+    (doJailbreak super.monad-par);
 
   # 2023-04-03: plugins disabled for hls 1.10.0.0 based on
   #
