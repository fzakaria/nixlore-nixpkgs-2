From: "Jeff Slight" <jslight90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/drbd: fix configuration of systemd service
Date: Mon, 19 Apr 2021 21:24:51 +0000
Message-ID: <119904.patch.b351654e99a0@nixpkgs.nixlore.dev>
In-Reply-To: <119904@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904/commits/b351654e99a0abb05180063110a46cd4da1cfdcf
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/drbd.nix       | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/drbd.nix b/nixos/modules/services/network-filesystems/drbd.nix
index 3d0acc4c97cf..9e0cf3cead2b 100644
--- a/nixos/modules/services/network-filesystems/drbd.nix
+++ b/nixos/modules/services/network-filesystems/drbd.nix
@@ -51,13 +51,28 @@ let cfg = config.services.drbd; in
       { source = pkgs.writeText "drbd.conf" cfg.config; };
 
     systemd.services.drbd = {
+      description = "Distributed Replicated Block Device";
       after = [ "systemd-udev.settle.service" "network.target" ];
       wants = [ "systemd-udev.settle.service" ];
       wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = "yes";
+      };
+      preStart = ''
+        # Check the configuration file for syntax errors
+        ${pkgs.drbd}/bin/drbdadm sh-nop
+      '';
       script = ''
+        # Activate all resources on start
         ${pkgs.drbd-utils}/bin/drbdadm up all
       '';
-      serviceConfig.ExecStop = ''
+      reload = ''
+        # Re-adjust everything on reload
+        ${pkgs.drbd-utils}/bin/drbdadm adjust all
+      '';
+      preStop = ''
+        # Deactivate all resources on stop
         ${pkgs.drbd-utils}/bin/drbdadm down all
       '';
     };
