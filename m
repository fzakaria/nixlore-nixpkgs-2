From: "Ellie Hermaszewska" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/57] haskellPackages.ghcup: remove obsolete test fix
Date: Fri, 05 Nov 2021 06:45:11 +0000
Message-ID: <144707.patch.02fb0e220223@nixpkgs.nixlore.dev>
In-Reply-To: <144707@nixpkgs.nixlore.dev>
References: <144707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144707/commits/02fb0e220223377f46dfefb0bab7a09a37cde8e9
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix          | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d81c32cc7b51..aa2997f71f18 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1948,17 +1948,10 @@ EOT
   hspec-golden-aeson_0_9_0_0 = dontCheck super.hspec-golden-aeson_0_9_0_0;
 
   # 2021-10-02: Doesn't compile with optics < 0.4
-  ghcup = overrideCabal (super.ghcup.override {
+  ghcup = super.ghcup.override {
     hspec-golden-aeson = self.hspec-golden-aeson_0_9_0_0;
     optics = self.optics_0_4;
-  }) (drv: {
-    # golden files are not shipped with the hackage tarball and hspec-golden-aeson
-    # needs some encouraging to create the missing files after version 0.8.0.0.
-    # See: https://gitlab.haskell.org/haskell/ghcup-hs/-/issues/255
-    preCheck = assert drv.version == "0.1.17.2"; ''
-      export CREATE_MISSING_GOLDEN=yes
-    '' + (drv.preCheck or "");
-  });
+  };
 
   # Break out of "Cabal < 3.2" constraint.
   stylish-haskell = doJailbreak super.stylish-haskell;
