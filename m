From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/61] haskellPackages.nix-linter: remove unnecessary jailbreak
Date: Sat, 17 Jul 2021 05:29:54 +0000
Message-ID: <130424.patch.3199c9188a3c@nixpkgs.nixlore.dev>
In-Reply-To: <130424@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424/commits/3199c9188a3c979faad4c9c216333854541e9e4c
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 460146969b17..3afae5da3c2c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1915,8 +1915,4 @@ EOT
     assert pkgs.lib.versionOlder self.hspec.version "2.8.2";
     doJailbreak super.graphql;
 
-  # Too strict bounds on hnix
-  # https://github.com/Synthetica9/nix-linter/issues/56
-  nix-linter = doJailbreak super.nix-linter;
-
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
