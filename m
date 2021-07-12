From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Partially revert "lib/modules: Drop mkStrict and mkFixStrictness"
Date: Mon, 12 Jul 2021 05:32:55 +0000
Message-ID: <129993.patch.99bc203025a0@nixpkgs.nixlore.dev>
In-Reply-To: <129993@nixpkgs.nixlore.dev>
References: <129993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129993/commits/99bc203025a0ff1265eedc6ff3d6c7aa1f320c09
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkFixStrictness was never properly deprecated and should only be
removed after warning for some time.

This partially reverts commit 8fb9984690c878fcd768e967190957441de05d11.
---
 lib/default.nix | 4 ++--
 lib/modules.nix | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index ccfee2ebe303..ccae0bbc3ab4 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -115,8 +115,8 @@ let
       mergeModules' mergeOptionDecls evalOptionValue mergeDefinitions
       pushDownProperties dischargeProperties filterOverrides
       sortProperties fixupOptionType mkIf mkAssert mkMerge mkOverride
-      mkOptionDefault mkDefault mkForce mkVMOverride
-      mkOrder mkBefore mkAfter mkAliasDefinitions
+      mkOptionDefault mkDefault mkForce mkVMOverride mkStrict
+      mkFixStrictness mkOrder mkBefore mkAfter mkAliasDefinitions
       mkAliasAndWrapDefinitions fixMergeModules mkRemovedOptionModule
       mkRenamedOptionModule mkMergedOptionModule mkChangedOptionModule
       mkAliasOptionModule doRename;
diff --git a/lib/modules.nix b/lib/modules.nix
index 58c6cda58e49..99b9a8a31eac 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -713,6 +713,10 @@ rec {
   mkForce = mkOverride 50;
   mkVMOverride = mkOverride 10; # used by ‘nixos-rebuild build-vm’
 
+  mkStrict = builtins.trace "`mkStrict' is obsolete; use `mkOverride 0' instead." (mkOverride 0);
+
+  mkFixStrictness = id; # obsolete, no-op
+
   mkOrder = priority: content:
     { _type = "order";
       inherit priority content;
