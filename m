From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib.meta: init setPrioRecursively
Date: Thu, 14 Sep 2023 10:01:40 +0000
Message-ID: <255086.patch.df954e5bf546@nixpkgs.nixlore.dev>
In-Reply-To: <255086@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086/commits/df954e5bf546bdfdfc33036f71107a60f88a490b
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix | 2 +-
 lib/meta.nix    | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 1ddfda984e33..4971f04834fd 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -119,7 +119,7 @@ let
     inherit (self.derivations) lazyDerivation defaultOutput
       outputsFor setOutputsToInstall;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
-      appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
+      appendToName mapDerivationAttrset setPrio setPrioRecursively lowPrio lowPrioSet hiPrio
       hiPrioSet getLicenseFromSpdxId getExe getExe';
     inherit (self.filesystem) pathType pathIsDirectory pathIsRegularFile
       packagesFromDirectoryRecursive;
diff --git a/lib/meta.nix b/lib/meta.nix
index 5d5f71d6c3cb..d59f06311617 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -54,6 +54,11 @@ rec {
   */
   setPrio = priority: addMetaAttrs { inherit priority; };
 
+  # Set the nix-env priority of a package recursively, including all its outputs
+  setPrioRecursively = priority: drv: setPrio priority drv // (lib.listToAttrs (
+    map (output: lib.nameValuePair output (setPrioRecursively priority drv.${output})) drv.outputs
+  ));
+
   /* Decrease the nix-env priority of the package, i.e., other
      versions/variants of the package will be preferred.
   */
