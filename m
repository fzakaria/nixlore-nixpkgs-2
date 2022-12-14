From: "Bruno Inec" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] let systemd handle /var/lib/goeland creation
Date: Wed, 14 Dec 2022 16:32:25 +0000
Message-ID: <206099.patch.8f10857af43c@nixpkgs.nixlore.dev>
In-Reply-To: <206099@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099/commits/8f10857af43c0f43fa1c64aa19add3e509ad7734
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/goeland.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
index aeeee97ea41c..e4a32de1dc3c 100644
--- a/nixos/modules/services/mail/goeland.nix
+++ b/nixos/modules/services/mail/goeland.nix
@@ -34,14 +34,15 @@ in
   };
 
   config = mkIf cfg.enable {
-    systemd.tmpfiles.rules = [ "d ${cfg.databaseDirectory} 0750 goeland goeland -" ];
-
     services.goeland.settings.database = "${cfg.databaseDirectory}/goeland.db";
 
     systemd.services.goeland = {
       serviceConfig = let confFile = tomlFormat.generate "config.toml" cfg.settings; in {
         ExecStart = "${pkgs.goeland}/bin/goeland run -c ${confFile}";
         User = "goeland";
+        Group = "goeland";
+        StateDirectory = "goeland";
+        StateDirectoryMode = "0750";
       };
       startAt = cfg.schedule;
     };
