From: "Ellie Hermaszewska" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] haskellPackages.haskell-ci-unstable: bump attoparsec dependency
Date: Wed, 19 Jan 2022 21:36:51 +0000
Message-ID: <155728.patch.52744a374d35@nixpkgs.nixlore.dev>
In-Reply-To: <155728@nixpkgs.nixlore.dev>
References: <155728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155728/commits/52744a374d3530defd40828e7689700a30f1c276
X-GitHub-Login: florpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1b765bee00b4..ae1ff8fd2368 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1880,7 +1880,10 @@ self: super: {
       rev = "8311a999b8e8be3aa31f65f314def256aa2d5535";
       sha256 = "169jaqm4xs2almmvqsk567wayxs0g6kn0l5877c03hzr3d9ykrav";
     };
-  } self.haskell-ci;
+  } super.haskell-ci).overrideScope (self: super: {
+    attoparsec = self.attoparsec_0_14_4;
+    Cabal = self.Cabal_3_6_2_0;
+  });
 
   Frames-streamly = super.Frames-streamly.override {
     relude = super.relude_1_0_0_1;
