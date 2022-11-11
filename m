From: "Gabriella Gonzalez" <gabriella@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] haskell.packages.ghc94.{or,four}molu: Disable fixity-th flag
Date: Fri, 11 Nov 2022 18:34:37 +0000
Message-ID: <200740.patch.524ddeb34f94@nixpkgs.nixlore.dev>
In-Reply-To: <200740@nixpkgs.nixlore.dev>
References: <200740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200740/commits/524ddeb34f94a60029bb7835cbe095ffdf647e0e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/tweag/ormolu/issues/941
---
 .../haskell-modules/configuration-ghc-9.4.x.nix           | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 420c80404ed2..caf964eee520 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -220,4 +220,12 @@ in {
     hls-retrie-plugin = null;
     hls-splice-plugin = null;
   };
+
+  # https://github.com/tweag/ormolu/issues/941
+  ormolu = overrideCabal (drv: {
+    libraryHaskellDepends = drv.libraryHaskellDepends ++ [ self.file-embed ];
+  }) (disableCabalFlag "fixity-th" super.ormolu);
+  fourmolu = overrideCabal (drv: {
+    libraryHaskellDepends = drv.libraryHaskellDepends ++ [ self.file-embed ];
+  }) (disableCabalFlag "fixity-th" super.fourmolu);
 }
