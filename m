From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] nixos/config/nix: Move nix.check*
Date: Wed, 05 Jul 2023 13:06:40 +0000
Message-ID: <241690.patch.19e33831c698@nixpkgs.nixlore.dev>
In-Reply-To: <241690@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690/commits/19e33831c698da6b2e8a5d9a49b3f63b896fe219
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix.nix               | 16 ++++++++++++++++
 nixos/modules/services/misc/nix-daemon.nix | 16 ----------------
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index af2d8678b6ce..3161f1309214 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -134,6 +134,22 @@ in
 
   options = {
     nix = {
+      checkConfig = mkOption {
+        type = types.bool;
+        default = true;
+        description = lib.mdDoc ''
+          If enabled, checks that Nix can parse the generated nix.conf.
+        '';
+      };
+
+      checkAllErrors = mkOption {
+        type = types.bool;
+        default = true;
+        description = lib.mdDoc ''
+          If enabled, checks the nix.conf parsing for any kind of error. When disabled, checks only for unknown settings.
+        '';
+      };
+
       settings = mkOption {
         type = types.submodule {
           freeformType = semanticConfType;
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index c6adfec04fda..87b8d068912b 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -300,22 +300,6 @@ in
         '';
       };
 
-      checkConfig = mkOption {
-        type = types.bool;
-        default = true;
-        description = lib.mdDoc ''
-          If enabled, checks that Nix can parse the generated nix.conf.
-        '';
-      };
-
-      checkAllErrors = mkOption {
-        type = types.bool;
-        default = true;
-        description = lib.mdDoc ''
-          If enabled, checks the nix.conf parsing for any kind of error. When disabled, checks only for unknown settings.
-        '';
-      };
-
       registry = mkOption {
         type = types.attrsOf (types.submodule (
           let
