From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] haskellPackages.composite-base: patch for template-haskell 2.17
Date: Mon, 07 Mar 2022 20:15:44 +0000
Message-ID: <163203.patch.b68dc5365f65@nixpkgs.nixlore.dev>
In-Reply-To: <163203@nixpkgs.nixlore.dev>
References: <163203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163203/commits/b68dc5365f65312edcc16a3de2854d891de8c757
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix         | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index aac6960dcb5e..5c4f877ffca4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1923,7 +1923,17 @@ self: super: {
   # https://github.com/ConferOpenSource/composite/issues/50
   # Remove overrides when assert fails.
   composite-base = assert super.composite-base.version == "0.7.5.0";
-    doJailbreak super.composite-base;
+    overrideCabal (drv: {
+      patches = drv.patches or [] ++ [
+        (pkgs.fetchpatch {
+          name = "composite-base-template-haskell-2.17.patch";
+          url = "https://github.com/ConferOpenSource/composite/commit/4ca7562d46a0cdfae3afacf194134db768450a02.patch";
+          sha256 = "143rp8g2bskf2hxszahpg72gvagj4qnw87ikswlbal0p7gfd8zii";
+          stripLen = 1;
+        })
+      ];
+      jailbreak = true;
+    }) super.composite-base;
   composite-aeson = assert super.composite-aeson.version == "0.7.5.0";
     doJailbreak super.composite-aeson;
 
