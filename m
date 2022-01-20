From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/system/build: Extract
Date: Thu, 20 Jan 2022 14:13:08 +0000
Message-ID: <155883.patch.172ac3d46df7@nixpkgs.nixlore.dev>
In-Reply-To: <155883@nixpkgs.nixlore.dev>
References: <155883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155883/commits/172ac3d46df733fde8516f477c7b08fd1f56fac0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracting system.build into its own module allows other modules
that do not depend on e.g. toplevel to be evaluated, used and
tested in isolation.
---
 nixos/modules/system/activation/top-level.nix | 10 +---------
 nixos/modules/system/build.nix                | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+), 9 deletions(-)
 create mode 100644 nixos/modules/system/build.nix

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 1c588ff96918..e10d668ad2cf 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -139,21 +139,13 @@ in
 
 {
   imports = [
+    ../build.nix
     (mkRemovedOptionModule [ "nesting" "clone" ] "Use `specialisation.«name» = { inheritParentConfig = true; configuration = { ... }; }` instead.")
     (mkRemovedOptionModule [ "nesting" "children" ] "Use `specialisation.«name».configuration = { ... }` instead.")
   ];
 
   options = {
 
-    system.build = mkOption {
-      internal = true;
-      default = {};
-      type = types.lazyAttrsOf types.unspecified;
-      description = ''
-        Attribute set of derivations used to setup the system.
-      '';
-    };
-
     specialisation = mkOption {
       default = {};
       example = lib.literalExpression "{ fewJobsManyCores.configuration = { nix.buildCores = 0; nix.maxJobs = 1; }; }";
diff --git a/nixos/modules/system/build.nix b/nixos/modules/system/build.nix
new file mode 100644
index 000000000000..a8fc5dc78be5
--- /dev/null
+++ b/nixos/modules/system/build.nix
@@ -0,0 +1,18 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options = {
+
+    system.build = mkOption {
+      internal = true;
+      default = {};
+      type = types.lazyAttrsOf types.unspecified;
+      description = ''
+        Attribute set of derivations used to set up the system.
+      '';
+    };
+
+  };
+}
