From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] haskell.packages.ghc8107.haskell-language-server: Fix build
Date: Fri, 18 Feb 2022 17:25:11 +0000
Message-ID: <160733.patch.2460c8b1a536@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733/commits/2460c8b1a5366846e669cf13100e9c1838a8a5fe
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index 7c6565072c13..e3f1bca39e84 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -94,10 +94,13 @@ self: super: {
       "-f-fourmolu"
       "-f-stylishhaskell"
       "-f-brittany"
+      "-f-hlint"
     ]
   (super.haskell-language-server.override {
     # Not buildable on 8.10
     hls-fourmolu-plugin = null;
+    # https://github.com/haskell/haskell-language-server/issues/2728
+    hls-hlint-plugin = null;
   });
 
   # ormolu 0.3 requires Cabal == 3.4
