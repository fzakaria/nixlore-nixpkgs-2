From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh: default askpass programs
Date: Tue, 16 Feb 2021 21:01:38 +0000
Message-ID: <113339.patch.2bb4609ab14f@nixpkgs.nixlore.dev>
In-Reply-To: <113339@nixpkgs.nixlore.dev>
References: <113339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113339/commits/2bb4609ab14fb35bc9119c215cd5ccb03aa49f46
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set the askpass program for seahorse and plasma5 to prevent #75867

Fixes #75867
---
 nixos/modules/programs/seahorse.nix           |  2 --
 nixos/modules/programs/ssh.nix                | 22 +++++++++++++++----
 .../services/x11/desktop-managers/plasma5.nix |  2 --
 3 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/seahorse.nix b/nixos/modules/programs/seahorse.nix
index b229d2a2c0db..c08b0a85374c 100644
--- a/nixos/modules/programs/seahorse.nix
+++ b/nixos/modules/programs/seahorse.nix
@@ -31,8 +31,6 @@ with lib;
 
   config = mkIf config.programs.seahorse.enable {
 
-    programs.ssh.askPassword = mkDefault "${pkgs.gnome3.seahorse}/libexec/seahorse/ssh-askpass";
-
     environment.systemPackages = [
       pkgs.gnome3.seahorse
     ];
diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index d4a7769bbd6d..794966054164 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -8,13 +8,27 @@ let
 
   cfg  = config.programs.ssh;
 
-  askPassword = cfg.askPassword;
+  xserverCfg = config.services.xserver;
+
+  x11AskPass = "${pkgs.x11_ssh_askpass}/libexec/x11-ssh-askpass";
+
+  defaultAskPassword =
+    # Use neutral askpass program if both are enabled
+    if config.programs.seahorse.enable && xserverCfg.desktopManager.plasma5.enable then
+      x11AskPass
+    else if config.programs.seahorse.enable then
+      # Seahorse ssh-askpass is used in GNOME3 and other gtk desktops
+      "${pkgs.gnome3.seahorse}/libexec/seahorse/ssh-askpass"
+    else if xserverCfg.desktopManager.plasma5.enable then
+      "${pkgs.plasma5.ksshaskpass.out}/bin/ksshaskpass"
+    else
+      x11AskPass;
 
   askPasswordWrapper = pkgs.writeScript "ssh-askpass-wrapper"
     ''
       #! ${pkgs.runtimeShell} -e
       export DISPLAY="$(systemctl --user show-environment | ${pkgs.gnused}/bin/sed 's/^DISPLAY=\(.*\)/\1/; t; d')"
-      exec ${askPassword}
+      exec ${cfg.askPassword}
     '';
 
   knownHosts = map (h: getAttr h cfg.knownHosts) (attrNames cfg.knownHosts);
@@ -35,7 +49,7 @@ in
 
       askPassword = mkOption {
         type = types.str;
-        default = "${pkgs.x11_ssh_askpass}/libexec/x11-ssh-askpass";
+        default = defaultAskPassword;
         description = "Program used by SSH to ask for passwords.";
       };
 
@@ -297,7 +311,7 @@ in
         fi
       '';
 
-    environment.variables.SSH_ASKPASS = optionalString config.services.xserver.enable askPassword;
+    environment.variables.SSH_ASKPASS = optionalString config.services.xserver.enable cfg.askPassword;
 
   };
 }
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 44ee079b8173..08680d68398b 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -338,8 +338,6 @@ in
         serif = [ "Noto Serif" ];
       };
 
-      programs.ssh.askPassword = mkDefault "${plasma5.ksshaskpass.out}/bin/ksshaskpass";
-
       # Enable helpful DBus services.
       services.udisks2.enable = true;
       services.upower.enable = config.powerManagement.enable;
