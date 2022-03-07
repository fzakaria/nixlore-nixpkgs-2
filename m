From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] haskellPackages.tasty-discover: fix build with tasty-hspec >= 1.2
Date: Mon, 07 Mar 2022 20:15:21 +0000
Message-ID: <163203.patch.bf8bd354dd2a@nixpkgs.nixlore.dev>
In-Reply-To: <163203@nixpkgs.nixlore.dev>
References: <163203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163203/commits/bf8bd354dd2ac363a7ac09b9bd4ffa7335d52b23
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 116fdafef384..b2647ea9e036 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -447,6 +447,26 @@ self: super: {
 
   # Depends on itself for testing
   tasty-discover = overrideCabal (drv: {
+    # Compatibility with tasty-hspec >= 1.1.7 requires a patch and a dependency on hspec
+    patches = drv.patches or [] ++ [
+      # Intermediate patch so fix applies
+      (pkgs.fetchpatch {
+        url = "https://github.com/haskell-works/tasty-discover/commit/67b022f5945abdfb71ca31fca7910abc7effe043.patch";
+        sha256 = "1x539qa2871fiahw9zjxyyqz86v4ib7k7fv9hdvvxcrrfw3zwl66";
+      })
+      # Actual fix
+      (pkgs.fetchpatch {
+        name = "tasty-hspec-1.1.7-compat.patch";
+        url = "https://github.com/haskell-works/tasty-discover/commit/98d3c464f33129e38fa9c0fcdfb1847dfb0490b9.patch";
+        sha256 = "01a8ni3lyh1wql7aghl41nd2c9m6gcn1i77bh3pygh6r403x771p";
+      })
+    ];
+    testHaskellDepends = drv.testHaskellDepends or [] ++ [
+      self.hspec
+    ];
+    # https://github.com/haskell-works/tasty-discover/issues/17
+    jailbreak = true; # allow tasty-hspec >= 1.2
+
     preBuild = ''
       export PATH="$PWD/dist/build/tasty-discover:$PATH"
     '' + (drv.preBuild or "");
