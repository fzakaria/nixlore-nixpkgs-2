From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.derivations: init defaultOutput, outputsFor, setOutputsToInstall
Date: Thu, 14 Sep 2023 10:01:38 +0000
Message-ID: <255086.patch.cc35e3aead47@nixpkgs.nixlore.dev>
In-Reply-To: <255086@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086/commits/cc35e3aead47c8448419c179fe6c6d52ad09ebe0
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix     |  3 ++-
 lib/derivations.nix | 24 ++++++++++++++++++++++++
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index f6c94ae91634..1ddfda984e33 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -116,7 +116,8 @@ let
     inherit (self.customisation) overrideDerivation makeOverridable
       callPackageWith callPackagesWith extendDerivation hydraJob
       makeScope makeScopeWithSplicing makeScopeWithSplicing';
-    inherit (self.derivations) lazyDerivation;
+    inherit (self.derivations) lazyDerivation defaultOutput
+      outputsFor setOutputsToInstall;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
       hiPrioSet getLicenseFromSpdxId getExe getExe';
diff --git a/lib/derivations.nix b/lib/derivations.nix
index 5b7ed1868e86..fec734c3ec8d 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -98,4 +98,28 @@ in
       # `lazyDerivation` caller knew a shortcut, be taken from there.
       meta = args.meta or checked.meta;
     } // passthru;
+
+    defaultOutput = drv: (drv.${(lib.head (drv.outputs or [ "out" ]))}
+      or (throw "something is up with the outputs of this derivation: ${drv}")) // {
+        # We want the generic derivation without outputs specified so that
+        # we can set `meta.outputsToInstall` later.
+        outputSpecified = false;
+      };
+
+    setOutputsToInstall = drv: outputsToInstall:
+      if lib.length outputsToInstall > 0 then
+        drv // {
+          meta = (drv.meta or {}) // {
+            outputsToInstall = lib.filter
+              (output: (drv.${output} or null) != null)
+              outputsToInstall;
+          };
+        }
+      else drv;
+
+    outputsFor = drv:
+      if drv.outputSpecified or false then
+        [ drv.outputName ]
+      else
+        ((drv.meta or {}).outputsToInstall or [ (drv.outputName or "out") ]);
 }
