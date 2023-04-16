From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lirc: Remove socket activation
Date: Sun, 16 Apr 2023 16:18:39 +0000
Message-ID: <226500.patch.e445d86d4849@nixpkgs.nixlore.dev>
In-Reply-To: <226500@nixpkgs.nixlore.dev>
References: <226500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226500/commits/e445d86d48499e3698a62fd673eb50d52333f1da
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Socket activation causes the first connection to the `/run/lirc/lircd`
socket to reach void. Only the second and subsequent connections
reach the `lircd` daemon properly.
---
 nixos/modules/services/hardware/lirc.nix | 26 +-----------------------
 1 file changed, 1 insertion(+), 25 deletions(-)

diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
index 5b1a8d10c729..1c0efee1a3f1 100644
--- a/nixos/modules/services/hardware/lirc.nix
+++ b/nixos/modules/services/hardware/lirc.nix
@@ -42,44 +42,20 @@ in {
     # Note: LIRC executables raises a warning, if lirc_options.conf do not exists
     environment.etc."lirc/lirc_options.conf".text = cfg.options;
 
-    passthru.lirc.socket = "/run/lirc/lircd";
-
     environment.systemPackages = [ pkgs.lirc ];
 
-    systemd.sockets.lircd = {
-      description = "LIRC daemon socket";
-      wantedBy = [ "sockets.target" ];
-      socketConfig = {
-        ListenStream = config.passthru.lirc.socket;
-        SocketUser = "lirc";
-        SocketMode = "0660";
-      };
-    };
-
     systemd.services.lircd = let
       configFile = pkgs.writeText "lircd.conf" (builtins.concatStringsSep "\n" cfg.configs);
     in {
       description = "LIRC daemon service";
       after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
 
       unitConfig.Documentation = [ "man:lircd(8)" ];
 
       serviceConfig = {
         RuntimeDirectory = ["lirc" "lirc/lock"];
 
-        # Service runtime directory and socket share same folder.
-        # Following hacks are necessary to get everything right:
-
-        # 1. prevent socket deletion during stop and restart
-        RuntimeDirectoryPreserve = true;
-
-        # 2. fix runtime folder owner-ship, happens when socket activation
-        #    creates the folder
-        PermissionsStartOnly = true;
-        ExecStartPre = [
-          "${pkgs.coreutils}/bin/chown lirc /run/lirc/"
-        ];
-
         ExecStart = ''
           ${pkgs.lirc}/bin/lircd --nodaemon \
             ${escapeShellArgs cfg.extraArguments} \
