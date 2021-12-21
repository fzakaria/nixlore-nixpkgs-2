From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/53] haskellPackages.minio-hs: disable ordering dependent test case
Date: Tue, 21 Dec 2021 14:29:20 +0000
Message-ID: <151578.patch.f9b337d15ef8@nixpkgs.nixlore.dev>
In-Reply-To: <151578@nixpkgs.nixlore.dev>
References: <151578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151578/commits/f9b337d15ef8ef58d3b36f29dfbec6a2afaa0fd6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e6c10f725116..380ff1f9fff3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2220,6 +2220,12 @@ self: super: {
       "-p" "!/asLens.set/&&!/complex.set/&&!/multipleKeys.set/"
     ] ++ drv.testFlags or [];
   }) super.aeson-quick;
+  # https://github.com/minio/minio-hs/issues/165
+  minio-hs = overrideCabal (drv: {
+    testFlags = [
+      "-p" "!/Test mkSelectRequest/"
+    ] ++ drv.testFlags or [];
+  }) super.minio-hs;
 
   # golden files expect an old version of hpack, so tests fail intermittently
   # TODO: maybe disable golden test suite altogether? this will happen again as
