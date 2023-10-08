From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] refactor: combine scripted and networkd WakeOnLan config
Date: Sun, 08 Oct 2023 00:30:56 +0000
Message-ID: <259658.patch.f5f1751b1ffc@nixpkgs.nixlore.dev>
In-Reply-To: <259658@nixpkgs.nixlore.dev>
References: <259658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259658/commits/f5f1751b1ffcd936fc5964c3075943ee39621cf2
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces-scripted.nix |  2 --
 nixos/modules/tasks/network-interfaces-systemd.nix  | 10 ----------
 nixos/modules/tasks/network-interfaces.nix          | 10 ++++++++++
 3 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 67ef152c4b65..da4aa916d655 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -61,8 +61,6 @@ let
           MACAddress = i.macAddress;
         } // optionalAttrs (i.mtu != null) {
           MTUBytes = toString i.mtu;
-        } // optionalAttrs (i.wakeOnLan.enable == true) {
-          WakeOnLan = concatStringsSep " " i.wakeOnLan.policy;
         };
       };
     in listToAttrs (map createNetworkLink interfaces);
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 1ef168d6079c..53097e21c642 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -389,16 +389,6 @@ in
         };
       })))
       vlanNetworks
-      {
-        systemd.network.links = pipe interfaces [
-          (filter (i: i.wakeOnLan.enable))
-          (map (i: nameValuePair "40-${i.name}" {
-            matchConfig.OriginalName = i.name;
-            linkConfig.WakeOnLan = concatStringsSep " " i.wakeOnLan.policy;
-          }))
-          listToAttrs
-        ];
-      }
     ];
 
     # We need to prefill the slaved devices with networking options
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index fe77a444595a..27a1ee78c78b 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1460,6 +1460,16 @@ in
       ]
       ++ bridgeStp;
 
+    # Wake-on-LAN configuration is shared by the scripted and networkd backends.
+    systemd.network.links = pipe interfaces [
+      (filter (i: i.wakeOnLan.enable))
+      (map (i: nameValuePair "40-${i.name}" {
+        matchConfig.OriginalName = i.name;
+        linkConfig.WakeOnLan = concatStringsSep " " i.wakeOnLan.policy;
+      }))
+      listToAttrs
+    ];
+
     # The network-interfaces target is kept for backwards compatibility.
     # New modules must NOT use it.
     systemd.targets.network-interfaces =
