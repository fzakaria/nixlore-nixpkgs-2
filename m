From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] haskellPackages: remove versioned references to hspec-meta-2.10.5
Date: Wed, 28 Jun 2023 17:48:46 +0000
Message-ID: <240387.patch.e97404a52fd1@nixpkgs.nixlore.dev>
In-Reply-To: <240387@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387/commits/e97404a52fd14ac72e1ea245b3abc9e42a301305
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the default version now, so the versioned attribute no longer exists.
---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6ab8718829ee..a94a65c1ba7b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1634,13 +1634,10 @@ self: super: {
     hspec-discover = self.hspec-discover_2_11_1;
     hspec-core = self.hspec-core_2_11_1;
   });
-  hspec-discover_2_11_1 = doDistribute (super.hspec-discover_2_11_1.override {
-    hspec-meta = self.hspec-meta_2_10_5;
-  });
+  hspec-discover_2_11_1 = doDistribute super.hspec-discover_2_11_1;
   # Need to disable tests to prevent an infinite recursion if hspec-core_2_11_1
   # is overlayed to hspec-core.
   hspec-core_2_11_1 = doDistribute (dontCheck (super.hspec-core_2_11_1.override {
-    hspec-meta = self.hspec-meta_2_10_5;
     hspec-expectations = self.hspec-expectations_0_8_3;
   }));
 
