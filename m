From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Revert "maintainer lib test: extract maintainer module"
Date: Mon, 20 Jun 2022 23:27:21 +0000
Message-ID: <178382.patch.62ce2c14d292@nixpkgs.nixlore.dev>
In-Reply-To: <178382@nixpkgs.nixlore.dev>
References: <178382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178382/commits/62ce2c14d2925b4cd618bb69b51ac662fe8c84cf
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3ac995a5680610000f36c855435062626cde1bed.
---
 lib/tests/maintainer-module.nix | 31 -------------------------------
 lib/tests/maintainers.nix       | 32 +++++++++++++++++++++++++++++++-
 2 files changed, 31 insertions(+), 32 deletions(-)
 delete mode 100644 lib/tests/maintainer-module.nix

diff --git a/lib/tests/maintainer-module.nix b/lib/tests/maintainer-module.nix
deleted file mode 100644
index 8cf8411b476a..000000000000
--- a/lib/tests/maintainer-module.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, ... }:
-let
-  inherit (lib) types;
-in {
-  options = {
-    name = lib.mkOption {
-      type = types.str;
-    };
-    email = lib.mkOption {
-      type = types.str;
-    };
-    matrix = lib.mkOption {
-      type = types.nullOr types.str;
-      default = null;
-    };
-    github = lib.mkOption {
-      type = types.nullOr types.str;
-      default = null;
-    };
-    githubId = lib.mkOption {
-      type = types.nullOr types.ints.unsigned;
-      default = null;
-    };
-    keys = lib.mkOption {
-      type = types.listOf (types.submodule {
-        options.fingerprint = lib.mkOption { type = types.str; };
-      });
-      default = [];
-    };
-  };
-}
diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
index d9d21ea74fbe..aa10cc0fb4af 100644
--- a/lib/tests/maintainers.nix
+++ b/lib/tests/maintainers.nix
@@ -7,13 +7,43 @@
 
 let
   inherit (lib) types;
+
+  maintainerModule = { config, ... }: {
+    options = {
+      name = lib.mkOption {
+        type = types.str;
+      };
+      email = lib.mkOption {
+        type = types.str;
+      };
+      matrix = lib.mkOption {
+        type = types.nullOr types.str;
+        default = null;
+      };
+      github = lib.mkOption {
+        type = types.nullOr types.str;
+        default = null;
+      };
+      githubId = lib.mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+      };
+      keys = lib.mkOption {
+        type = types.listOf (types.submodule {
+          options.fingerprint = lib.mkOption { type = types.str; };
+        });
+        default = [];
+      };
+    };
+  };
+
   checkMaintainer = handle: uncheckedAttrs:
   let
       prefix = [ "lib" "maintainers" handle ];
       checkedAttrs = (lib.modules.evalModules {
         inherit prefix;
         modules = [
-          ./maintainer-module.nix
+          maintainerModule
           {
             _file = toString ../../maintainers/maintainer-list.nix;
             config = uncheckedAttrs;
