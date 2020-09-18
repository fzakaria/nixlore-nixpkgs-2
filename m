From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] haskellPackages.ghcide: Fix build
Date: Fri, 18 Sep 2020 17:37:44 +0000
Message-ID: <98227.patch.59617bc142f9@nixpkgs.nixlore.dev>
In-Reply-To: <98227@nixpkgs.nixlore.dev>
References: <98227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98227/commits/59617bc142f959d5e0e5f37efdbb9e53085932ea
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 18ec7ea30212..bf7b5b9ffa52 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1209,14 +1209,9 @@ self: super: {
 
   # this will probably need to get updated with every ghcide update,
   # we need an override because ghcide is tracking haskell-lsp closely.
-  ghcide = dontCheck (appendPatch (super.ghcide.override {
+  ghcide = dontCheck (super.ghcide.overrideScope (self: super: {
     hie-bios = dontCheck super.hie-bios_0_7_1;
     lsp-test = dontCheck self.lsp-test_0_11_0_5;
-  }) (pkgs.fetchpatch {
-    # This patch loosens the hie-bios upper bound.
-    # It is already merged into upstream and won‘t be needed for ghcide 0.4.0
-    url = "https://github.com/haskell/ghcide/commit/3e1b3620948870a4da8808ca0c0897fbd3ecad16.patch";
-    sha256 = "1jwn7jgi740x6wwv1k0mz9d4z0b9p3mzs54pdg4nfq0h2v7zxchz";
   }));
 
   # hasn‘t bumped upper bounds
