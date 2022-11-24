From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix executable name
Date: Thu, 24 Nov 2022 14:52:26 +0000
Message-ID: <202686.patch.e96297900451@nixpkgs.nixlore.dev>
In-Reply-To: <202686@nixpkgs.nixlore.dev>
References: <202686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202686/commits/e96297900451833a555405873128540aa23417c3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7f761fe60905081166a0bc07474a64683574754)
---
 .../services/monitoring/prometheus/exporters/unifi-poller.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix b/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
index d1c82b2fd1c2..cfb7a3a8a4ca 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
@@ -30,7 +30,7 @@ in {
   };
 
   serviceOpts.serviceConfig = {
-    ExecStart = "${pkgs.unifi-poller}/bin/unifi-poller --config ${configFile}";
+    ExecStart = "${pkgs.unifi-poller}/bin/unpoller --config ${configFile}";
     DynamicUser = false;
   };
 }
