From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/teamviewer: fix for non-NetworkManager environments
Date: Sun, 06 Nov 2022 18:50:27 +0000
Message-ID: <199880.patch.b1ea77c80f78@nixpkgs.nixlore.dev>
In-Reply-To: <199880@nixpkgs.nixlore.dev>
References: <199880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199880/commits/b1ea77c80f783c2e9400ec816ebedaf239699f2d
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/teamviewer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/teamviewer.nix b/nixos/modules/services/monitoring/teamviewer.nix
index f77b194c5656..9b1278317943 100644
--- a/nixos/modules/services/monitoring/teamviewer.nix
+++ b/nixos/modules/services/monitoring/teamviewer.nix
@@ -30,7 +30,7 @@ in
       description = "TeamViewer remote control daemon";
 
       wantedBy = [ "multi-user.target" ];
-      after = [ "NetworkManager-wait-online.service" "network.target" "dbus.service" ];
+      after = [ "network-online.target" "network.target" "dbus.service" ];
       requires = [ "dbus.service" ];
       preStart = "mkdir -pv /var/lib/teamviewer /var/log/teamviewer";
 
