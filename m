From: "Giulio De Pasquale" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd: Add onSuccess module option for units
Date: Wed, 06 Apr 2022 15:37:27 +0000
Message-ID: <167550.patch.75244f777ea9@nixpkgs.nixlore.dev>
In-Reply-To: <167550@nixpkgs.nixlore.dev>
References: <167550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167550/commits/75244f777ea92072d0c3f4141527db0ad8e8cc90
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-unit-options.nix    | 9 +++++++++
 nixos/modules/system/boot/systemd.nix | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index 8029ba0e3f6c..95e674d59116 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -220,6 +220,15 @@ in rec {
         this unit enters the "failed" state.
       '';
     };
+    
+    onSuccess = mkOption {
+      default = [];
+      type = types.listOf types.str;
+      description = ''
+        A list of one or more units that are activated when
+        this unit enters the "inactive" state.
+      '';
+    };
 
     startLimitBurst = mkOption {
        type = types.int;
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 4019af63ad35..4250e80d7669 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -251,6 +251,8 @@ let
           Documentation = toString config.documentation; }
         // optionalAttrs (config.onFailure != []) {
           OnFailure = toString config.onFailure; }
+        // optionalAttrs (config.onSuccess != []) {
+          OnSuccess = toString config.onSuccess; }
         // optionalAttrs (options.startLimitIntervalSec.isDefined) {
           StartLimitIntervalSec = toString config.startLimitIntervalSec;
         } // optionalAttrs (options.startLimitBurst.isDefined) {
