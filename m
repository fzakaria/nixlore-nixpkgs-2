From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/teamviewer: fix issue #96633
Date: Tue, 12 Oct 2021 23:59:50 +0000
Message-ID: <141426.patch.0a3f88cb6e4a@nixpkgs.nixlore.dev>
In-Reply-To: <141426@nixpkgs.nixlore.dev>
References: <141426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141426/commits/0a3f88cb6e4a86810e27c3014dd4b606c7e18292
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add teamviewer package as a dbus package now that the
client / server communication depends on dbus.
---
 nixos/modules/services/monitoring/teamviewer.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/teamviewer.nix b/nixos/modules/services/monitoring/teamviewer.nix
index ce9e57a187cd..4e2ef3cbc0b7 100644
--- a/nixos/modules/services/monitoring/teamviewer.nix
+++ b/nixos/modules/services/monitoring/teamviewer.nix
@@ -24,6 +24,8 @@ in
 
     environment.systemPackages = [ pkgs.teamviewer ];
 
+    services.dbus.packages = [ pkgs.teamviewer ];
+
     systemd.services.teamviewerd = {
       description = "TeamViewer remote control daemon";
 
