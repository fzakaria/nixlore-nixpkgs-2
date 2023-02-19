From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] lib.inspectMkDerivationArgs: init, alternative to .drvAttrs for __cleanArgs packages
Date: Sun, 19 Feb 2023 23:30:59 +0000
Message-ID: <217243.patch.7a0bba883e4e@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/7a0bba883e4e923fce72a4b8b512cd3da091dcbb
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix     | 2 +-
 lib/derivations.nix | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 0424db36b2e9..9230c3ddb2cc 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -113,7 +113,7 @@ let
     inherit (self.customisation) overrideDerivation makeOverridable
       callPackageWith callPackagesWith extendDerivation hydraJob
       makeScope makeScopeWithSplicing;
-    inherit (self.derivations) lazyDerivation;
+    inherit (self.derivations) inspectMkDerivationArgs lazyDerivation;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
       hiPrioSet getLicenseFromSpdxId getExe;
diff --git a/lib/derivations.nix b/lib/derivations.nix
index dce98b46ddb9..ef8122f440a3 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -98,4 +98,7 @@ in
       # `lazyDerivation` caller knew a shortcut, be taken from there.
       meta = args.meta or checked.meta;
     } // passthru;
+
+  inspectMkDerivationArgs = drv:
+    (drv.overrideAttrs (o: { passthru.__inspectArgs = o; })).__inspectArgs;
 }
