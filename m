From: "Bruno Inec" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Apply suggestion
Date: Wed, 14 Dec 2022 16:32:27 +0000
Message-ID: <206099.patch.5edf9bd76ffb@nixpkgs.nixlore.dev>
In-Reply-To: <206099@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099/commits/5edf9bd76ffb0ac02bbd4d70c3c330d4267b5d78
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aaron Andersen <aaron@fosslib.net>
---
 nixos/modules/services/mail/goeland.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
index de2f7b457d7a..c407ffafcf18 100644
--- a/nixos/modules/services/mail/goeland.nix
+++ b/nixos/modules/services/mail/goeland.nix
@@ -40,13 +40,17 @@ in
     services.goeland.settings.database = "${cfg.stateDir}/goeland.db";
 
     systemd.services.goeland = {
-      serviceConfig = let confFile = tomlFormat.generate "config.toml" cfg.settings; in {
-        ExecStart = "${pkgs.goeland}/bin/goeland run -c ${confFile}";
-        User = "goeland";
-        Group = "goeland";
-        StateDirectory = "goeland";
-        StateDirectoryMode = "0750";
-      };
+      serviceConfig = let confFile = tomlFormat.generate "config.toml" cfg.settings; in mkMerge [
+        {
+          ExecStart = "${pkgs.goeland}/bin/goeland run -c ${confFile}";
+          User = "goeland";
+          Group = "goeland";
+        }
+        (mkIf (cfg.stateDir == "/var/lib/goeland") {
+          StateDirectory = "goeland";
+          StateDirectoryMode = "0750";
+        })
+      ];
       startAt = cfg.schedule;
     };
 
