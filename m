From: "Nathan Lincoln" <nlincoln@Nathans-MBP.attlocal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mastodon: Add `cleanupMediaCache` option
Date: Mon, 10 Oct 2022 02:35:46 +0000
Message-ID: <195311.patch.59396c5a109b@nixpkgs.nixlore.dev>
In-Reply-To: <195311@nixpkgs.nixlore.dev>
References: <195311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195311/commits/59396c5a109b74eb38f4745d3669e97d444f38e0
X-GitHub-Login: cursedquail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a `cleanupMediaCache` cron to the mastodon service.

This adds a cron to periodically clean up the mastodon media cache, in
order to keep disk usage down. Documentation is taken from the
official mastodon documentation.

https://docs.joinmastodon.org/admin/tootctl/#media
---
 nixos/modules/services/web-apps/mastodon.nix | 48 ++++++++++++++++++++
 nixos/tests/web-apps/mastodon.nix            |  5 ++
 2 files changed, 53 insertions(+)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 779e7d4ad44b..d621f24631e6 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -403,6 +403,35 @@ in {
         };
       };
 
+      cleanupMediaCache = {
+        enable = lib.mkEnableOption (lib.mdDoc ''
+        Periodically use `tootctl media remove` to remove locally cached copies of media attachments from other servers.
+        '');
+
+        days = lib.mkOption {
+          description = lib.mdDoc "How old media attachments have to be before they are removed.";
+          type = lib.types.int;
+          default = 7;
+        };
+
+        concurrency = lib.mkOption {
+          description = lib.mdDoc "The number of workers to use for this task.";
+          type = lib.types.int;
+          default = 5;
+        };
+        interval = lib.mkOption {
+          type = lib.types.str;
+          default = "daily";
+          example = "00:00";
+          description = lib.mdDoc ''
+            Run at this interval. Runs by default at midnight every day.
+
+            The format is described in
+            {manpage}`systemd.time(7)`.
+          '';
+        };
+      };
+
       package = lib.mkOption {
         type = lib.types.package;
         default = pkgs.mastodon;
@@ -575,6 +604,25 @@ in {
       path = with pkgs; [ file imagemagick ffmpeg ];
     };
 
+    systemd.services.mastodon-media-remove = lib.mkIf cfg.cleanupMediaCache.enable {
+      description = "tootctl media remove";
+      after = ["mastodon-web.target"];
+      wantedBy = ["network.target"];
+
+      serviceConfig = {
+        Type = "oneshot";
+        User = cfg.user;
+        ExecStart = "${mastodonEnv} ${cfg.package}/bin/tootctl media remove --days=${cfg.cleanupMediaCache.days} --concurrency=${cfg.cleanupMediaCache.concurrency}";
+      };
+    };
+
+    systemd.timers.mastodon-media-remove = lib.mkIf cfg.cleanupMediaCache.enable {
+      description = "Timer for mastodon-media-remove";
+      partOf = [ "mastodon-media-remove.service" ];
+      wantedBy = [ "timers.target" ];
+      timerConfig.OnCalendar = cfg.cleanupMediaCache.interval;
+    };
+
     services.nginx = lib.mkIf cfg.configureNginx {
       enable = true;
       recommendedProxySettings = true; # required for redirections to work
diff --git a/nixos/tests/web-apps/mastodon.nix b/nixos/tests/web-apps/mastodon.nix
index 279a1c59169f..ab2cf0161829 100644
--- a/nixos/tests/web-apps/mastodon.nix
+++ b/nixos/tests/web-apps/mastodon.nix
@@ -103,6 +103,9 @@ in
         extraConfig = {
           EMAIL_DOMAIN_ALLOWLIST = "example.com";
         };
+        cleanupMediaCache = {
+          enable = true;
+        };
       };
     };
 
@@ -135,6 +138,8 @@ in
     server.wait_for_unit("mastodon-sidekiq.service")
     server.wait_for_unit("mastodon-streaming.service")
     server.wait_for_unit("mastodon-web.service")
+    # Make sure media remove command is set up correctly
+    server.wait_for_unit("mastodon-media-remove")
     server.wait_for_open_port(55000)
     server.wait_for_open_port(55001)
 
