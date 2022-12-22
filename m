From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos: Add helper for assertions/warnings in assertions.nix
Date: Thu, 22 Dec 2022 00:56:23 +0000
Message-ID: <207187.patch.ba42c2849bad@nixpkgs.nixlore.dev>
In-Reply-To: <207187@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187/commits/ba42c2849badc97cc2a2d714c722215d11aa845d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to 8ea31ec79afd308b8fb88ec88b0e3bb6683c44d9, but rebased and
using config.checkAndWarn instead of config._module.checkAndWarn.

Compared to https://github.com/NixOS/nixpkgs/pull/406940, this
- reduces the interface complexity
  - removing two parameters
- makes it easier to evolve the assertions and warnings functionality
  - by keeping the interface (module) and implementation (function) in
    sync
  - providing a standard option for triggering the assertions and warnings,
    which is relevant when the normal trigger is avoided by the caller,
    but the caller still wants the checks to be performed.
---
 nixos/modules/image/repart.nix                |  2 +-
 nixos/modules/misc/assertions.nix             | 25 ++++++++++++++++---
 nixos/modules/system/activation/top-level.nix |  2 +-
 3 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index a44a2e5f9ea3..1b3a07196a06 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -404,7 +404,7 @@ in
           inherit fileSystems definitionsDirectory mkfsEnv;
         };
       in
-      lib.asserts.checkAssertWarn cfg.assertions cfg.warnings val;
+      cfg.assertAndWarn val;
   };
 
   meta.maintainers = with lib.maintainers; [
diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
index ae8fa710b2b8..93ed416d40bc 100644
--- a/nixos/modules/misc/assertions.nix
+++ b/nixos/modules/misc/assertions.nix
@@ -1,4 +1,10 @@
-{ lib, ... }:
+{
+  config,
+  lib,
+  options,
+  ...
+}:
+
 {
 
   options = {
@@ -31,8 +37,19 @@
       '';
     };
 
+    assertAndWarn = lib.mkOption {
+      description = ''
+        A function that prints the ${options.warnings} and returns its argument if the ${options.assertions} all pass.
+        Otherwise, it throws an error with the assertion messages.
+      '';
+    };
+
   };
-  # impl of assertions is in
-  # - <nixpkgs/nixos/modules/system/activation/top-level.nix>
-  # - <nixpkgs/nixos/modules/system/service/portable/lib.nix>
+
+  config = {
+
+    assertAndWarn = val: lib.asserts.checkAssertWarn config.assertions config.warnings val;
+
+  };
+
 }
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index c218bb15ba14..4c1dabcfc8d3 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -80,7 +80,7 @@ let
   );
 
   # Handle assertions and warnings
-  baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
+  baseSystemAssertWarn = config.assertAndWarn baseSystem;
 
   # Replace runtime dependencies
   system =
