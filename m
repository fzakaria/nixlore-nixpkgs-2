From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/53] haskellPackages.aeson-deriving: disable ordering dependent tests
Date: Tue, 21 Dec 2021 14:29:09 +0000
Message-ID: <151578.patch.71e3d4dbb1e6@nixpkgs.nixlore.dev>
In-Reply-To: <151578@nixpkgs.nixlore.dev>
References: <151578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151578/commits/71e3d4dbb1e6369c5378c7ee370162d3690d79fc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 241f5b9cf0f7..5845387a4251 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2192,5 +2192,7 @@ self: super: {
       "--match" "/should sanitize weird field and record names/"
     ] ++ drv.testFlags or [];
   }) super.json-to-haskell;
+  # https://github.com/fieldstrength/aeson-deriving/issues/5
+  aeson-deriving = dontCheck super.aeson-deriving;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
