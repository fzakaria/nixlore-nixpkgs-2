From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: add service to propagate status of activationScripts
Date: Tue, 03 Jan 2023 22:18:55 +0000
Message-ID: <208942.patch.89431b202675@nixpkgs.nixlore.dev>
In-Reply-To: <208942@nixpkgs.nixlore.dev>
References: <208942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208942/commits/89431b2026755cc450af47a9d935e7ab81eca131
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change makes `systemctl --failed` indicate the result of the NixOS
activation scripts, instead of making their failure only visible if you
(1) manually look at system logs or (2) run the activation script
manually.

I'm re-using the existing /run/nixos directory for the (runtime) state.
---
 .../system/activation/activation-script.nix       | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 338fc1911c01..b7d0d8360e7a 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -78,6 +78,10 @@ let
       # used as a garbage collection root.
       ln -sfn "$(readlink -f "$systemConfig")" /run/current-system
 
+      # Write a state file for nixos-activation-scripts-status.service.
+      mkdir -p /run/nixos/activation-scripts
+      echo "$_status" >/run/nixos/activation-scripts/exit_status
+
       exit $_status
     '';
 
@@ -317,6 +321,17 @@ in
       source ${config.system.build.earlyMountScript}
     '';
 
+    # A service that propagates the exit code of the activation scripts so that
+    # `systemctl --failed` shows if any of them failed.
+    systemd.services.nixos-activation-scripts-status = lib.mkIf (!config.system.nixos-init.enable) {
+      wantedBy = [ "multi-user.target" ];
+      script = ''
+        exit_status="$(cat /run/nixos/activation-scripts/exit_status)"
+        echo "NixOS activation scripts finished with exit code $exit_status"
+        exit "$exit_status"
+      '';
+    };
+
     systemd.user = lib.mkIf config.system.activatable {
       services.nixos-activation = {
         description = "Run user-specific NixOS activation";
