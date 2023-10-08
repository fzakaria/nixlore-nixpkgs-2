From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/network-interfaces-systemd: fix WakeOnLan
Date: Sun, 08 Oct 2023 00:30:55 +0000
Message-ID: <259658.patch.d290c309f40d@nixpkgs.nixlore.dev>
In-Reply-To: <259658@nixpkgs.nixlore.dev>
References: <259658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259658/commits/d290c309f40dff0e8e38f610ea20340cabac488e
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WakeOnLan= was configured when using the scripted backend but not the
networkd backend. The other link options are set in the .network file
when using networkd, but WakeOnLan= is only available in a .link file.
---
 nixos/modules/tasks/network-interfaces-systemd.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 53097e21c642..1ef168d6079c 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -389,6 +389,16 @@ in
         };
       })))
       vlanNetworks
+      {
+        systemd.network.links = pipe interfaces [
+          (filter (i: i.wakeOnLan.enable))
+          (map (i: nameValuePair "40-${i.name}" {
+            matchConfig.OriginalName = i.name;
+            linkConfig.WakeOnLan = concatStringsSep " " i.wakeOnLan.policy;
+          }))
+          listToAttrs
+        ];
+      }
     ];
 
     # We need to prefill the slaved devices with networking options
