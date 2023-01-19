From: "Tal Walter" <talw10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.FailT: unbreak
Date: Thu, 19 Jan 2023 03:20:52 +0000
Message-ID: <211511.patch.e45345fd318b@nixpkgs.nixlore.dev>
In-Reply-To: <211511@nixpkgs.nixlore.dev>
References: <211511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211511/commits/e45345fd318b495f8f2b4ccd97f8cb4dd3a8ee90
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package overrides didn't seem to be sorted in any particular way so override was
placed next to a similar one
---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 .../configuration-hackage2nix/broken.yaml                | 1 -
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ec9b70f4a0ce..85229a7c477d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2173,6 +2173,15 @@ self: super: {
     testTarget = "tests";
   }) super.conduit-aeson;
 
+  # Ships a broken Setup.hs
+  # https://github.com/lehins/FailT/issues/1
+  FailT = overrideCabal (drv: {
+    postPatch = ''
+      ${drv.postPatch or ""}
+      rm Setup.hs
+    '';
+  }) super.FailT;
+
   # Disabling doctests.
   regex-tdfa = overrideCabal {
     testTarget = "regex-tdfa-unittest";
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 5a230e0ffa15..5d798b46af75 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1444,7 +1444,6 @@ broken-packages:
   - fadno-braids
   - fadno-xml
   - failable-list
-  - FailT
   - failure-detector
   - fake
   - fake-type
