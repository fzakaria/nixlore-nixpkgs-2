From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] Revert "lib.inspectMkDerivationArgs: init, alternative to .drvAttrs for __cleanArgs packages"
Date: Sun, 19 Feb 2023 23:31:16 +0000
Message-ID: <217243.patch.c24b772883a6@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/c24b772883a6c9d0ecbb494850353d25d7b4196d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was too unergonomic to be the only method for retrieving
these. By introducing the `internals` attribute for this purpose
instead, we restore easy access without setting any wrong
expectations regarding the stability of the contents.

This reverts commit 01eea717c474d25b1636f9ee93c9f7bf95907fc6.
---
 lib/default.nix     | 2 +-
 lib/derivations.nix | 3 ---
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 9230c3ddb2cc..0424db36b2e9 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -113,7 +113,7 @@ let
     inherit (self.customisation) overrideDerivation makeOverridable
       callPackageWith callPackagesWith extendDerivation hydraJob
       makeScope makeScopeWithSplicing;
-    inherit (self.derivations) inspectMkDerivationArgs lazyDerivation;
+    inherit (self.derivations) lazyDerivation;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
       hiPrioSet getLicenseFromSpdxId getExe;
diff --git a/lib/derivations.nix b/lib/derivations.nix
index ef8122f440a3..dce98b46ddb9 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -98,7 +98,4 @@ in
       # `lazyDerivation` caller knew a shortcut, be taken from there.
       meta = args.meta or checked.meta;
     } // passthru;
-
-  inspectMkDerivationArgs = drv:
-    (drv.overrideAttrs (o: { passthru.__inspectArgs = o; })).__inspectArgs;
 }
