From: "Kazutoshi Noguchi" <noguchi.kazutosi+Az0Gjft4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] softether: use the same serviceConfig as upstream
Date: Thu, 10 Aug 2023 05:25:18 +0000
Message-ID: <248287.patch.0fd20fff86bf@nixpkgs.nixlore.dev>
In-Reply-To: <248287@nixpkgs.nixlore.dev>
References: <248287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248287/commits/0fd20fff86bf5bd5065bcbd02e8e8e10c408de1f
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* https://github.com/SoftEtherVPN/SoftEtherVPN_Stable/tree/v4.42-9798-rtm/systemd
---
 .../modules/services/networking/softether.nix | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/nixos/modules/services/networking/softether.nix b/nixos/modules/services/networking/softether.nix
index 262089d2631a..407ad306994f 100644
--- a/nixos/modules/services/networking/softether.nix
+++ b/nixos/modules/services/networking/softether.nix
@@ -85,6 +85,16 @@ in
           Type = "forking";
           ExecStart = "${package}/bin/vpnserver start";
           ExecStop = "${package}/bin/vpnserver stop";
+          KillMode = "process";
+          Restart = "on-failure";
+
+          # Hardening
+          PrivateTmp = true;
+          ProtectHome = true;
+          ProtectSystem = "full";
+          ReadOnlyPaths = [ "/" ];
+          ReadWritePaths = [ "-${cfg.dataDir}/vpnserver" ];
+          CapabilityBoundingSet = [ "CAP_NET_ADMIN" "CAP_NET_BIND_SERVICE" "CAP_NET_BROADCAST" "CAP_NET_RAW" "CAP_SYS_NICE" "CAP_SYSLOG" "CAP_SETUID" ];
         };
       };
     })
@@ -97,6 +107,16 @@ in
           Type = "forking";
           ExecStart = "${package}/bin/vpnbridge start";
           ExecStop = "${package}/bin/vpnbridge stop";
+          KillMode = "process";
+          Restart = "on-failure";
+
+          # Hardening
+          PrivateTmp = true;
+          ProtectHome = true;
+          ProtectSystem = "full";
+          ReadOnlyPaths = [ "/" ];
+          ReadWritePaths = [ "-${cfg.dataDir}/vpnbridge" ];
+          CapabilityBoundingSet = [ "CAP_NET_ADMIN" "CAP_NET_BIND_SERVICE" "CAP_NET_BROADCAST" "CAP_NET_RAW" "CAP_SYS_NICE" "CAP_SYSLOG" "CAP_SETUID" ];
         };
       };
     })
@@ -109,6 +129,16 @@ in
           Type = "forking";
           ExecStart = "${package}/bin/vpnclient start";
           ExecStop = "${package}/bin/vpnclient stop";
+          KillMode = "process";
+          Restart = "on-failure";
+
+          # Hardening
+          PrivateTmp = true;
+          ProtectHome = true;
+          ProtectSystem = "full";
+          ReadOnlyPaths = [ "/" ];
+          ReadWritePaths = [ "-${cfg.dataDir}/vpnclient" ];
+          CapabilityBoundingSet = [ "CAP_NET_ADMIN" "CAP_NET_BIND_SERVICE" "CAP_NET_BROADCAST" "CAP_NET_RAW" "CAP_SYS_NICE" "CAP_SYSLOG" "CAP_SETUID" ];
         };
         postStart = ''
             sleep 1
