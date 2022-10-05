From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] cachix: 0.8.1 -> 1.0.1
Date: Wed, 05 Oct 2022 04:11:48 +0000
Message-ID: <194536.patch.38e441d51aea@nixpkgs.nixlore.dev>
In-Reply-To: <194536@nixpkgs.nixlore.dev>
References: <194536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194536/commits/38e441d51aeab98d11ce756b48136d59f75a0791
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 22a4cca451d0..bb3a8e19357c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2562,15 +2562,30 @@ self: super: {
   shower = doJailbreak (dontCheck super.shower);
 
   cachix = overrideCabal (drv: {
-    version = "0.8.1";
+    version = "1.0.1";
     src = pkgs.fetchFromGitHub {
       owner = "cachix";
       repo = "cachix";
-      rev = "v0.8.1";
-      sha256 = "sha256-s9JoWsDUVGWhPWLNsvrYK7OlcPZhLO63fo4gN/r4uwU=";
+      rev = "v1.0.1";
+      sha256 = "sha256-ImI1EOZCJ9f6avS+0MY+ITYwrIzvy2B0hPfeKCdCZxo=";
     };
     postUnpack = "sourceRoot=$sourceRoot/cachix";
-  }) super.cachix;
+    postPatch = ''
+      sed -i 's/1.0.0/1.0.1/' cachix.cabal
+      sed -i '/import Protolude/a import Data.List (isSuffixOf)' src/Cachix/Client/WatchStore.hs
+      sed -ir 's/[(]toS)/(option, toS)/' src/Cachix/Client/OptionsParser.hs
+    '';
+  }) (addBuildDepends [super.extra super.lukko] super.cachix);
+  cachix-api = overrideCabal (drv: {
+    version = "1.0.1";
+    src = pkgs.fetchFromGitHub {
+      owner = "cachix";
+      repo = "cachix";
+      rev = "v1.0.1";
+      sha256 = "sha256-ImI1EOZCJ9f6avS+0MY+ITYwrIzvy2B0hPfeKCdCZxo=";
+    };
+    postUnpack = "sourceRoot=$sourceRoot/cachix-api";
+  }) (addBuildDepend super.deriving-aeson super.cachix-api);
 
   # The shipped Setup.hs file is broken.
   csv = overrideCabal (drv: { preCompileBuildDriver = "rm Setup.hs"; }) super.csv;
