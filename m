From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] gitit: patch for Stackage LTS-21 compat
Date: Wed, 28 Jun 2023 17:49:23 +0000
Message-ID: <240387.patch.7f77b75171bd@nixpkgs.nixlore.dev>
In-Reply-To: <240387@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387/commits/7f77b75171bdb36252dc3f9bfcca638e29f62a19
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix        | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9d2a93acc077..f9003e2739c6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1326,15 +1326,22 @@ self: super: {
     Cabal-syntax = self.Cabal-syntax_3_10_1_0;
   }));
 
-  # 2022-03-12: Pick patches from master for compat with Stackage Nightly
-  # 2022-12-07: Lift bounds to allow dependencies shipped with LTS-20
-  #             https://github.com/jgm/gitit/pull/683
+  # 2022-03-12: Pick patches from master for compat with Stackage LTS-21
+  # 2023-07-04: Lift bounds to allow dependencies shipped with LTS-21
+  # Both patches can be dropped when gitit-0.15.1.1 is part of nixpkgs
   gitit = appendPatches [
     (fetchpatch {
       name = "gitit-fix-build-with-hoauth2-2.3.0.patch";
       url = "https://github.com/jgm/gitit/commit/fd534c0155eef1790500c834e612ab22cf9b67b6.patch";
       sha256 = "0hmlqkavn8hr0b4y4hxs1yyg0r79ylkzhzwy1dzbb3a2q86ydd2f";
     })
+    (fetchpatch {
+      name = "gitit-stackage-lts-21.patch";
+      url = "https://github.com/jgm/gitit/commit/4f81022f976f3eac623748dfc67487ccdcdc1684.patch";
+      sha256 = "1a0qcw1aq9ax0a6wm35ybqc21h9i3ydv1iiq7vp3nnm5ka0ry7yh";
+      # Intermediate patches would be required to make this apply, let's use jailbreak
+      excludes = [ "gitit.cabal" "stack.yaml" ];
+    })
   ] (doJailbreak super.gitit);
 
   # Test suite requires database
