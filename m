From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/activation-script: add option to diff system on user activation
Date: Tue, 03 Jan 2023 17:39:09 +0000
Message-ID: <208902.patch.846dbcc597c4@nixpkgs.nixlore.dev>
In-Reply-To: <208902@nixpkgs.nixlore.dev>
References: <208902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208902/commits/846dbcc597c4cd3156502a3a5508649109c11544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/activation-script.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 9a0e2be44ece..ed65e63314dc 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -181,7 +181,13 @@ in
           exit $_status
         '';
       };
+    };
 
+    system.showSystemDiffOnRebuild = mkOption {
+      type = lib.types.bool;
+      default = false;
+      example = true;
+      description = lib.mdDoc "Whether to enable diffing the system against the currently activated one on a NixOS system activation";
     };
 
     environment.usrbinenv = mkOption {
@@ -200,6 +206,11 @@ in
   config = {
     system.activationScripts.stdio = ""; # obsolete
 
+    system.userActivationScripts.diff = lib.mkIf config.system.showSystemDiffOnRebuild ''
+      if [[ -e /run/current-system ]]; then
+        ${config.nix.package}/bin/nix ---extra-experimental-features 'nix-command' store diff-closures /run/current-system "$systemConfig" || true
+      fi
+    '';
 
     system.activationScripts.var = ''
       # Various log/runtime directories.
