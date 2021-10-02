From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] haskellPackages.ghcup: assert that preCheck is still needed
Date: Sat, 02 Oct 2021 11:06:55 +0000
Message-ID: <140264.patch.7d77818c9ead@nixpkgs.nixlore.dev>
In-Reply-To: <140264@nixpkgs.nixlore.dev>
References: <140264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140264/commits/7d77818c9eade1fccb33901eef06f8b2e624086f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will start to fail when the fix has been released upstream.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3b2717ea1693..d8c096f1630c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1937,7 +1937,7 @@ EOT
     # golden files are not shipped with the hackage tarball and hspec-golden-aeson
     # needs some encouraging to create the missing files after version 0.8.0.0.
     # See: https://gitlab.haskell.org/haskell/ghcup-hs/-/issues/255
-    preCheck = ''
+    preCheck = assert drv.version == "0.1.17.2"; ''
       export CREATE_MISSING_GOLDEN=yes
     '' + (drv.preCheck or "");
   });
