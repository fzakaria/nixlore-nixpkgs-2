From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] haskellPackages.heterocephalus: patch for GHC 9.0
Date: Mon, 07 Mar 2022 20:15:52 +0000
Message-ID: <163203.patch.4fdc933fe5dc@nixpkgs.nixlore.dev>
In-Reply-To: <163203@nixpkgs.nixlore.dev>
References: <163203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163203/commits/4fdc933fe5dc766a7e3be1b16367d7f63fa959c5
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fb6b220d8f11..ad932458f735 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1078,6 +1078,20 @@ self: super: {
   # dontCheck: The test suite tries to mess with ALSA, which doesn't work in the build sandbox.
   xmobar = dontCheck super.xmobar;
 
+  # Pick GHC 9.0 compatibility patch from 1.0.5.5 release
+  heterocephalus = assert super.heterocephalus.version == "1.0.5.4";
+    overrideCabal (drv: {
+      patches = drv.patches or [] ++ [
+        (pkgs.fetchpatch {
+          url = "https://github.com/arowM/heterocephalus/commit/3d55a4031f2e555d42a3f418acd5013609f528a1.patch";
+          sha256 = "1apyn9pfzs8amaph80rnn0w8svs4g1cdw8d4f8i4md64yl0cf3r3";
+        })
+      ];
+      libraryHaskellDepends = drv.libraryHaskellDepends or [] ++ [
+        self.template-haskell-compat-v0208
+      ];
+    }) super.heterocephalus;
+
   # https://github.com/mgajda/json-autotype/issues/25
   json-autotype = dontCheck super.json-autotype;
 
