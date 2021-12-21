From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/53] haskell.packages.ghc901.hlint: 3.3.4 -> 3.3.5
Date: Tue, 21 Dec 2021 14:28:38 +0000
Message-ID: <151578.patch.a7e1fcdeca1f@nixpkgs.nixlore.dev>
In-Reply-To: <151578@nixpkgs.nixlore.dev>
References: <151578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151578/commits/a7e1fcdeca1fc06616d8970a381fa770a2a6f915
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haskell.packages.ghc921.hlint: adjust override
---
 .../development/haskell-modules/configuration-ghc-9.0.x.nix | 2 +-
 .../development/haskell-modules/configuration-ghc-9.2.x.nix | 6 ++----
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index 8a42854be785..2b4a1ef2171a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -117,7 +117,7 @@ self: super: {
   retry = dontCheck super.retry;
 
   # Hlint needs >= 3.3.4 for ghc 9 support.
-  hlint = super.hlint_3_3_4;
+  hlint = super.hlint_3_3_5;
 
   # 2021-09-18: ghc-api-compat and ghc-lib-* need >= 9.0.x versions for hls and hlint
   ghc-api-compat = doDistribute super.ghc-api-compat_9_0_1;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index 30cc6fb9efe3..e775319c1c61 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -210,7 +210,7 @@ self: super: {
   text-short = dontCheck super.text-short_0_1_4;
 
   # Use hlint from git for GHC 9.2.1 support
-  hlint = overrideCabal {
+  hlint = overrideSrc {
     version = "unstable-2021-12-12";
     src = pkgs.fetchFromGitHub {
       owner = "ndmitchell";
@@ -218,9 +218,7 @@ self: super: {
       rev = "77a9702e10b772a7695c08682cd4f450fd0e9e46";
       sha256 = "0hpp3iw7m7w2abr8vb86gdz3x6c8lj119zxln933k90ia7bmk8jc";
     };
-    revision = null;
-    editedCabalFile = null;
-  } (super.hlint_3_3_4.overrideScope (self: super: {
+  } (super.hlint_3_3_5.overrideScope (self: super: {
     ghc-lib-parser = self.ghc-lib-parser_9_2_1_20211101;
     ghc-lib-parser-ex = self.ghc-lib-parser-ex_9_2_0_1;
   }));
