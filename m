From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.streamly-lmdb: obtain deps from haskell fixpoint
Date: Fri, 30 Jun 2023 00:19:45 +0000
Message-ID: <240620.patch.b093dcab793f@nixpkgs.nixlore.dev>
In-Reply-To: <240620@nixpkgs.nixlore.dev>
References: <240620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240620/commits/b093dcab793f02ff763659d7046bb3688be7d4e9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make the package work in non-default haskell package sets. The
issue was introduced in a1a4c4d6296ec93e72dac23df6965681e384af74.

Resolves #240512.

(cherry picked from commit 1c9d518cb68960748e7784d655f75d3b89337597)
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cc416469b064..a82d0bdc33c5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -426,7 +426,7 @@ self: super: {
   streamly-lmdb = super.streamly-lmdb.override {
     streamly =
       assert (builtins.compareVersions pkgs.haskellPackages.streamly.version "0.9.0" < 0);
-        pkgs.haskellPackages.streamly_0_9_0;
+        self.streamly_0_9_0;
   };
 
   # base bound
