From: "Vincent Haupert" <vincent@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/envoy: use lists in `serviceConfig` where appropriate
Date: Thu, 09 Feb 2023 12:01:43 +0000
Message-ID: <215503.patch.827a4145a53e@nixpkgs.nixlore.dev>
In-Reply-To: <215503@nixpkgs.nixlore.dev>
References: <215503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215503/commits/827a4145a53e7304c2d42f1e37ac2ae1abeb5ff8
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using type `list` instead of `str` in `serviceConfig` entries which
accept multiple values allows easier extension of the unit
configuration.
---
 nixos/modules/services/networking/envoy.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
index 20cfebb79914..c6817f12f1b8 100644
--- a/nixos/modules/services/networking/envoy.nix
+++ b/nixos/modules/services/networking/envoy.nix
@@ -56,16 +56,16 @@ in
         ExecStart = "${pkgs.envoy}/bin/envoy -c ${validateConfig conf}";
         DynamicUser = true;
         Restart = "no";
-        CacheDirectory = "envoy";
-        LogsDirectory = "envoy";
-        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
-        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
-        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK AF_XDP";
+        CacheDirectory = [ "envoy" ];
+        LogsDirectory = [ "envoy" ];
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" "AF_NETLINK" "AF_XDP" ];
         SystemCallArchitectures = "native";
         LockPersonality = true;
         RestrictNamespaces = true;
         RestrictRealtime = true;
-        PrivateUsers = false;  # breaks CAP_NET_BIND_SERVICE
+        PrivateUsers = false; # breaks CAP_NET_BIND_SERVICE
         PrivateDevices = true;
         ProtectClock = true;
         ProtectControlGroups = true;
@@ -77,7 +77,7 @@ in
         ProtectHostname = true;
         ProtectSystem = "strict";
         UMask = "0066";
-        SystemCallFilter = "~@clock @module @mount @reboot @swap @obsolete @cpu-emulation";
+        SystemCallFilter = [ "~@clock" "~@module" "~@mount" "~@reboot" "~@swap" "~@obsolete" "~@cpu-emulation" ];
       };
     };
   };
