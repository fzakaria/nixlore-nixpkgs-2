From: "sinanmohd" <sinan@firemail.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/seatd: add readiness notification
Date: Thu, 24 Aug 2023 13:01:04 +0000
Message-ID: <251162.patch.e9e21be14888@nixpkgs.nixlore.dev>
In-Reply-To: <251162@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162/commits/e9e21be1488852e7032499711baf2a289f825e50
X-GitHub-Login: sinanmohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/seatd.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/desktops/seatd.nix b/nixos/modules/services/desktops/seatd.nix
index 32fff587ab3c8..51977dfd2153a 100644
--- a/nixos/modules/services/desktops/seatd.nix
+++ b/nixos/modules/services/desktops/seatd.nix
@@ -28,7 +28,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = with pkgs; [ seatd ];
+    environment.systemPackages = with pkgs; [ seatd sdnotify-wrapper ];
     users.groups.seat = lib.mkIf (cfg.group == "seat") {};
 
     systemd.services.seatd = {
@@ -39,8 +39,10 @@ in
       restartIfChanged = false;
 
       serviceConfig = {
-        Type = "simple";
-        ExecStart = "${pkgs.seatd.bin}/bin/seatd -u ${cfg.user} -g ${cfg.group} -l ${cfg.logLevel}";
+        Type = "notify";
+        NotifyAccess = "all";
+        SyslogIdentifier = "seatd";
+        ExecStart = "${pkgs.sdnotify-wrapper}/bin/sdnotify-wrapper ${pkgs.seatd.bin}/bin/seatd -n 1 -u ${cfg.user} -g ${cfg.group} -l ${cfg.logLevel}";
         RestartSec = 1;
         Restart = "always";
       };
