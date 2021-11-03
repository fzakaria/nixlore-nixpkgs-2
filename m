From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: add {pre,post}StartElevated
Date: Wed, 03 Nov 2021 12:58:23 +0000
Message-ID: <144444.patch.6f6246452753@nixpkgs.nixlore.dev>
In-Reply-To: <144444@nixpkgs.nixlore.dev>
References: <144444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144444/commits/6f6246452753ef05c15269189551ef073955e2a5
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/systemd-unit-options.nix       | 18 ++++++++++++++++++
 nixos/modules/system/boot/systemd.nix          |  4 ++--
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 4154389b2ce5..22f8bdfb37fb 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -286,6 +286,15 @@ in rec {
       '';
     };
 
+    preStartElevated = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether or not the preStart script should be executed with elevated privileges.
+        Equivalent to adding + to ExecPreStart.
+      '';
+    };
+
     postStart = mkOption {
       type = types.lines;
       default = "";
@@ -295,6 +304,15 @@ in rec {
       '';
     };
 
+    postStartElevated = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether or not the postStart script should be executed with elevated privileges.
+        Equivalent to adding + to ExecPostStart.
+      '';
+    };
+
     reload = mkOption {
       type = types.lines;
       default = "";
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 8fcf62d7fbff..4b264eafacc8 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -274,7 +274,7 @@ let
         }
         (mkIf (config.preStart != "")
           { serviceConfig.ExecStartPre =
-              [ (makeJobScript "${name}-pre-start" config.preStart) ];
+              [ ((optionalString config.preStartElevated "+") + (makeJobScript "${name}-pre-start" config.preStart)) ];
           })
         (mkIf (config.script != "")
           { serviceConfig.ExecStart =
@@ -282,7 +282,7 @@ let
           })
         (mkIf (config.postStart != "")
           { serviceConfig.ExecStartPost =
-              [ (makeJobScript "${name}-post-start" config.postStart) ];
+              [ ((optionalString config.postStartElevated "+") + (makeJobScript "${name}-post-start" config.postStart)) ];
           })
         (mkIf (config.reload != "")
           { serviceConfig.ExecReload =
