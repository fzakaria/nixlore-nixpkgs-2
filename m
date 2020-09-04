From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/packetbeat: Add link to master page of all configuration options for packetbeat and hardened the service to not require to be run as root
Date: Fri, 04 Sep 2020 19:43:07 +0000
Message-ID: <97152.patch.422705794366@nixpkgs.nixlore.dev>
In-Reply-To: <97152@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152/commits/4227057943661ceff1fc83a977bbeaad0e1e880c
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/packetbeat.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
index 6c13bc12bef1..cfe84ddc1922 100644
--- a/nixos/modules/services/logging/packetbeat.nix
+++ b/nixos/modules/services/logging/packetbeat.nix
@@ -115,6 +115,8 @@ in
         default = {};
         description = ''
           Any other configuration options you want to add.
+          See <link xlink:href='https://www.elastic.co/guide/en/beats/packetbeat/current/configuring-howto-packetbeat.html'/>
+          for all the configuration options available for packetbeat.
         '';
         example = ''
           output = {
@@ -251,6 +253,11 @@ in
 
       serviceConfig = mkMerge [
         {
+          DynamicUser = "yes";
+          AmbientCapabilities = [
+            "CAP_NET_RAW"
+            "CAP_NET_ADMIN"
+          ];
           ExecStart = ''
             ${cfg.package}/bin/packetbeat \
               -c ${format.generate "packetbeat.yml" cfg.settings} \
