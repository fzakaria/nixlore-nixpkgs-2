From: "Justin Evankovich" <justinevankovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/samba: fix race between network-online and winbindd
Date: Sun, 25 Oct 2020 14:27:32 +0000
Message-ID: <101652.patch.574b555d5522@nixpkgs.nixlore.dev>
In-Reply-To: <101652@nixpkgs.nixlore.dev>
References: <101652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101652/commits/574b555d552263af7c3b690cc2bd026b39db002f
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On startup, if winbindd starts before the network is up, name resolution will fail until winbindd is restarted.

See more: https://bugs.launchpad.net/ubuntu/+source/samba/+bug/1789097
---
 nixos/modules/services/network-filesystems/samba.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index d6e2904b3c36..76ec990e02fa 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -39,7 +39,10 @@ let
   daemonService = appName: args:
     { description = "Samba Service Daemon ${appName}";
 
-      after = [ (mkIf (cfg.enableNmbd && "${appName}" == "smbd") "samba-nmbd.service") ];
+      after = [
+        (mkIf (cfg.enableNmbd && "${appName}" == "smbd") "samba-nmbd.service")
+        (mkIf ("${appName}" == "winbindd") "network-online.target")
+      ];
       requiredBy = [ "samba.target" ];
       partOf = [ "samba.target" ];
 
