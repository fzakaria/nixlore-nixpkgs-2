From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/geoipupdate: Run the service right away one time
Date: Mon, 07 Jun 2021 11:34:37 +0000
Message-ID: <126058.patch.41c82cd57033@nixpkgs.nixlore.dev>
In-Reply-To: <126058@nixpkgs.nixlore.dev>
References: <126058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126058/commits/41c82cd57033ce8122899b8cf96dc824c7ce7e8d
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want to have to wait for the timer to expire for the updater
to make its first run. This adds a timer unit which triggers the
geoipupdate.service unit immediately, but only runs if the configured
DatabaseDirectory doesn't exist yet.
---
 nixos/modules/services/misc/geoipupdate.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
index 3cf8e5e1099f..15d6051fce56 100644
--- a/nixos/modules/services/misc/geoipupdate.nix
+++ b/nixos/modules/services/misc/geoipupdate.nix
@@ -152,6 +152,15 @@ in
         RuntimeDirectoryMode = 0700;
       };
     };
+
+    systemd.timers.geoipupdate-initial-run = {
+      wantedBy = [ "timers.target" ];
+      unitConfig.ConditionPathExists = "!${cfg.settings.DatabaseDirectory}";
+      timerConfig = {
+        Unit = "geoipupdate.service";
+        OnActiveSec = 0;
+      };
+    };
   };
 
   meta.maintainers = [ lib.maintainers.talyz ];
