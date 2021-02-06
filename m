From: "Daniel Wilson-Thomas" <daniel@mojotech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/dunst: Add missing frame/experimental config options
Date: Sat, 06 Feb 2021 06:14:56 +0000
Message-ID: <112100.patch.0eacd7f29aa6@nixpkgs.nixlore.dev>
In-Reply-To: <112100@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100/commits/0eacd7f29aa6837372326663e53d39c10a8c2cb1
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/dunst.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
index 9162fe698e94..1c4268b58cf3 100644
--- a/nixos/modules/services/x11/dunst.nix
+++ b/nixos/modules/services/x11/dunst.nix
@@ -49,6 +49,14 @@ options.services.dunst = {
     '';
   };
 
+  frameConfig = mkOption {
+    type = with types; attrsOf (oneOf [bool str int]);
+    default = {};
+    description = ''
+      The frame configuration for dunst.
+    '';
+  };
+
   urgencyConfig = {
     low = mkOption {
       type = with types; attrsOf (oneOf [bool str int]);
@@ -73,6 +81,14 @@ options.services.dunst = {
     };
   };
 
+  experimentalConfig = mkOption {
+    type = with types; attrsOf (oneOf [bool str int]);
+    default = {};
+    description = ''
+      The experimental configuration for dunst.
+    '';
+  };
+
   rules = mkOption {
     type = with types; attrsOf (oneOf [bool str int]);
     default = {};
@@ -118,6 +134,8 @@ config =
     allOptions = {
       global = cfg.globalConfig;
       shortcut = cfg.shortcutConfig;
+      frameConfig = cfg.frameConfig;
+      experimental = cfg.experimentalConfig;
       urgency_normal = cfg.urgencyConfig.normal;
       urgency_low = cfg.urgencyConfig.low;
       urgency_critical = cfg.urgencyConfig.critical;
