From: "Jeff Slight" <jslight90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/drbd: fix configuration of systemd service
Date: Thu, 14 Jan 2021 21:59:54 +0000
Message-ID: <109406.patch.ef88359d5df3@nixpkgs.nixlore.dev>
In-Reply-To: <109406@nixpkgs.nixlore.dev>
References: <109406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109406/commits/ef88359d5df340d88499818e8a586dbf302cfc7c
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/drbd.nix       | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/drbd.nix b/nixos/modules/services/network-filesystems/drbd.nix
index a1e03f241eae..13a9ffe75a4c 100644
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
+        ${pkgs.drbd}/sbin/drbdadm sh-nop
+      '';
       script = ''
+        # Activate all resources on start
         ${pkgs.drbd}/sbin/drbdadm up all
       '';
-      serviceConfig.ExecStop = ''
+      reload = ''
+        # Re-adjust everything on reload
+        ${pkgs.drbd}/sbin/drbdadm adjust all
+      '';
+      preStop = ''
+        # Deactivate all resources on stop
         ${pkgs.drbd}/sbin/drbdadm down all
       '';
     };
