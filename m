From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nixos/system/boot/bootloaders: assert at least one bootloader
Date: Sat, 22 Jul 2023 20:41:25 +0000
Message-ID: <244907.patch.3daf96c784c2@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/3daf96c784c275e6ef73819e4cf3d512cdbe893d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the system is not dysfunctional, even in cases of "no bootloader", e.g. direct boot.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/modules/system/boot/loader/bootloaders.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
index f1949524ffe5..3a7df352de55 100644
--- a/nixos/modules/system/boot/loader/bootloaders.nix
+++ b/nixos/modules/system/boot/loader/bootloaders.nix
@@ -2,9 +2,10 @@
 let
   inherit (lib) literalMD mkOption filterAttrs types mkIf;
   loaders = config.boot.loader;
+  enabledBootloaders = filterAttrs (utils.enabledBootloader options.boot.loader) loaders;
   foldEnabledBootloaders = fn: start:
     lib.lists.foldl fn start
-    (builtins.attrValues (filterAttrs (utils.enabledBootloader options.boot.loader) loaders));
+    (builtins.attrValues enabledBootloaders);
 in
 {
   meta = {
@@ -26,6 +27,16 @@ in
   };
 
   config = {
+    assertions = [
+      {
+        assertion = builtins.length (builtins.attrValues enabledBootloaders) > 0;
+        message = ''A NixOS system require a bootloader setup to be built.
+          Consider enabling the direct bootloader if you are booted via external means, e.g. QEMU, containers.
+          Or, use one of the standard available bootloader.
+          '';
+      }
+    ];
+
     system.build = let
       composedInnerBuilderScript =
         foldEnabledBootloaders (script: builder: ''
