From: "Eric Drechsel" <eric@pdxhub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hostapd: workaround bring up wlan bridge correctly
Date: Sat, 18 Sep 2021 01:19:44 +0000
Message-ID: <138348.patch.40764bb26eeb@nixpkgs.nixlore.dev>
In-Reply-To: <138348@nixpkgs.nixlore.dev>
References: <138348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138348/commits/40764bb26eeb89938f3413b4a21f96a2cf5efd87
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream: https://github.com/systemd/systemd/issues/936
---
 nixos/modules/services/networking/hostapd.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index f719ff59cc7f..2e948d329c00 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -212,6 +212,11 @@ in
 
         serviceConfig =
           { ExecStart = "${pkgs.hostapd}/bin/hostapd ${configFile}";
+            # ensure hostapd isn't marked started until wlan's operational state is "carrier" or higher
+            ExecStartPost = mkIf config.networking.useNetworkd [
+              "${pkgs.systemd}/lib/systemd/systemd-networkd-wait-online -i ${cfg.interface} -o carrier"
+              "networkctl reconfigure ${cfg.interface}" # bring up the bridge
+            ];
             Restart = "always";
           };
       };
