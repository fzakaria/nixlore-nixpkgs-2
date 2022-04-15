From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ...
Date: Fri, 15 Apr 2022 20:39:26 +0000
Message-ID: <168828.patch.99b22097683b@nixpkgs.nixlore.dev>
In-Reply-To: <168828@nixpkgs.nixlore.dev>
References: <168828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168828/commits/99b22097683b7e2ca06f9b87364ed0b1f585c4a8
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                               |  9 ++++++++
 .../modules/services/databases/aerospike.nix  | 23 ++++++-------------
 .../services/network-filesystems/ipfs.nix     |  2 +-
 .../services/networking/jitsi-videobridge.nix |  6 +++--
 .../modules/services/torrent/transmission.nix |  4 ++--
 5 files changed, 23 insertions(+), 21 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index abcdd1a894cc..bdbedc30a865 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -909,6 +909,15 @@ rec {
       inherit priority content;
     };
 
+  # The priority range from 801 to 899 is reserved for ordering of numbers.
+  # Nothing bad will happen if these priorities are used for other purposes as well.
+  # For example: boot.kernel.sysctl."net.core.rmem_max"
+  # Where higher numbers are supposed to "win" by having a lower priority,
+  # use this formula for calculating a good priority for a given number:
+  # 900-(log(number)-1)*10
+  # I chose this formula because it seems to give somewhat reasonable outputs for all values in Nixpkgs.
+  # If it doesn't fit, just make up your own priorities
+
   mkOptionDefault = mkOverride 1500; # priority of option defaults
   mkDefault = mkOverride 1000; # used in config sections of non-user modules to set a default
   mkImageMediaOverride = mkOverride 60; # image media profiles can be derived by inclusion into host config, hence needing to override host config, but do allow user to mkForce
diff --git a/nixos/modules/services/databases/aerospike.nix b/nixos/modules/services/databases/aerospike.nix
index 8109762aea78..e7f25004ae82 100644
--- a/nixos/modules/services/databases/aerospike.nix
+++ b/nixos/modules/services/databases/aerospike.nix
@@ -113,6 +113,13 @@ in
     };
     users.groups.aerospike.gid = config.ids.gids.aerospike;
 
+    boot.kernel.sysctl = {
+      "kernel.shmall" = mkOverride 813 4294967296;
+      "kernel.shmmax" = mkOverride 819 1073741824;
+      "net.core.rmem_max" = mkOverride 838 15728640;
+      "net.core.wmem_max" = mkOverride 843 5242880;
+    };
+
     systemd.services.aerospike = rec {
       description = "Aerospike server";
 
@@ -128,22 +135,6 @@ in
       };
 
       preStart = ''
-        if [ $(echo "$(${pkgs.procps}/bin/sysctl -n kernel.shmall) < 4294967296" | ${pkgs.bc}/bin/bc) == "1"  ]; then
-          echo "kernel.shmall too low, setting to 4G pages"
-          ${pkgs.procps}/bin/sysctl -w kernel.shmall=4294967296
-        fi
-        if [ $(echo "$(${pkgs.procps}/bin/sysctl -n kernel.shmmax) < 1073741824" | ${pkgs.bc}/bin/bc) == "1"  ]; then
-          echo "kernel.shmmax too low, setting to 1GB"
-          ${pkgs.procps}/bin/sysctl -w kernel.shmmax=1073741824
-        fi
-        if [ $(echo "$(cat /proc/sys/net/core/rmem_max) < 15728640" | ${pkgs.bc}/bin/bc) == "1" ]; then
-          echo "increasing socket buffer limit (/proc/sys/net/core/rmem_max): $(cat /proc/sys/net/core/rmem_max) -> 15728640"
-          echo 15728640 > /proc/sys/net/core/rmem_max
-        fi
-        if [ $(echo "$(cat /proc/sys/net/core/wmem_max) <  5242880" | ${pkgs.bc}/bin/bc) == "1"  ]; then
-          echo "increasing socket buffer limit (/proc/sys/net/core/wmem_max): $(cat /proc/sys/net/core/wmem_max) -> 5242880"
-          echo  5242880 > /proc/sys/net/core/wmem_max
-        fi
         install -d -m0700 -o ${serviceConfig.User} -g ${serviceConfig.Group} "${cfg.workDir}"
         install -d -m0700 -o ${serviceConfig.User} -g ${serviceConfig.Group} "${cfg.workDir}/smd"
         install -d -m0700 -o ${serviceConfig.User} -g ${serviceConfig.Group} "${cfg.workDir}/udf"
diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
index a670551d9f3b..1e4d3e00d3a8 100644
--- a/nixos/modules/services/network-filesystems/ipfs.nix
+++ b/nixos/modules/services/network-filesystems/ipfs.nix
@@ -210,7 +210,7 @@ in
     environment.variables.IPFS_PATH = cfg.dataDir;
 
     # https://github.com/lucas-clemente/quic-go/wiki/UDP-Receive-Buffer-Size
-    boot.kernel.sysctl."net.core.rmem_max" = mkDefault 2500000;
+    boot.kernel.sysctl."net.core.rmem_max" = mkOverride 846 2500000;
 
     programs.fuse = mkIf cfg.autoMount {
       userAllowOther = true;
diff --git a/nixos/modules/services/networking/jitsi-videobridge.nix b/nixos/modules/services/networking/jitsi-videobridge.nix
index abb0bd0a25e1..6b6ea42fca99 100644
--- a/nixos/modules/services/networking/jitsi-videobridge.nix
+++ b/nixos/modules/services/networking/jitsi-videobridge.nix
@@ -270,8 +270,10 @@ in
 
     # (from videobridge2 .deb)
     # this sets the max, so that we can bump the JVB UDP single port buffer size.
-    boot.kernel.sysctl."net.core.rmem_max" = mkDefault 10485760;
-    boot.kernel.sysctl."net.core.netdev_max_backlog" = mkDefault 100000;
+    boot.kernel.sysctl = {
+      "net.core.rmem_max" = mkOverride 840 10485760;
+      "net.core.netdev_max_backlog" = mkOverride 860 100000;
+    };
 
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall
       [ jvbConfig.videobridge.ice.tcp.port ];
diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index d12d8aa23980..1fc87d0d5c2d 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -423,8 +423,8 @@ in
       # https://trac.transmissionbt.com/browser/trunk/libtransmission/tr-udp.c?rev=11956.
       # at least up to the values hardcoded here:
       (mkIf cfg.settings.utp-enabled {
-        "net.core.rmem_max" = mkDefault "4194304"; # 4MB
-        "net.core.wmem_max" = mkDefault "1048576"; # 1MB
+        "net.core.rmem_max" = mkOverride 844 "4194304"; # 4MB
+        "net.core.wmem_max" = mkOverride 850 "1048576"; # 1MB
       })
       (mkIf cfg.performanceNetParameters {
         # Increase the number of available source (local) TCP and UDP ports to 49151.
