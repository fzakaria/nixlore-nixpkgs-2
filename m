From: "ayes-web" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreddit: add settings and defaults option to module
Date: Sun, 18 Jun 2023 23:45:58 +0000
Message-ID: <238493.patch.ee55204bf7ac@nixpkgs.nixlore.dev>
In-Reply-To: <238493@nixpkgs.nixlore.dev>
References: <238493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238493/commits/ee55204bf7ace784befd83d2fe90564cbf695a40
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/libreddit.nix | 153 ++++++++++++++++++++++
 1 file changed, 153 insertions(+)

diff --git a/nixos/modules/services/misc/libreddit.nix b/nixos/modules/services/misc/libreddit.nix
index fd58928d2821..2d271a405d47 100644
--- a/nixos/modules/services/misc/libreddit.nix
+++ b/nixos/modules/services/misc/libreddit.nix
@@ -9,6 +9,13 @@ let
     "--port ${toString cfg.port}"
     "--address ${cfg.address}"
   ]);
+
+  environment = concatStringsSep " " (
+    (mapAttrsToList (k: v: "LIBREDDIT_${toUpper k}=\"${v}\"") cfg.settings) ++
+    (mapAttrsToList (k: v: "LIBREDDIT_DEFAULT_${toUpper k}=\"${v}\"") cfg.defaults)
+  );
+
+  boolToFormat = b: if b then "on" else "off";
 in
 {
   options = {
@@ -42,6 +49,151 @@ in
         description = lib.mdDoc "Open ports in the firewall for the libreddit web interface";
       };
 
+      settings = {
+        sfw_only = mkOption {
+          type = types.bool;
+          default = false;
+          apply = boolToFormat;
+          description = lib.mdDoc "Enables SFW-only mode for the instance, i.e. all NSFW content is filtered.";
+        };
+        banner = mkOption {
+          type = types.str;
+          default = "";
+          description = lib.mdDoc "Allows the server to set a banner to be displayed. Currently this is displayed on the instance info page.";
+        };
+        robots_disable_indexing = mkOption {
+          type = types.bool;
+          default = false;
+          apply = boolToFormat;
+          description = lib.mdDoc "Disables indexing of the instance by search engines.";
+        };
+        pushshift_frontend = mkOption {
+          type = types.str;
+          default = "www.unddit.com";
+          example = "www.reveddit.com";
+          description = lib.mdDoc "Allows the server to set the Pushshift frontend to be used with \"removed\" links.";
+        };
+      };
+      defaults = {
+        theme = mkOption {
+          type = types.enum [
+            "system"
+            "light"
+            "dark"
+            "black"
+            "dracula"
+            "nord"
+            "laserwave"
+            "violet"
+            "gold"
+            "rosebox"
+            "gruvboxdark"
+            "gruvboxlight"
+          ];
+          default = "system";
+          example = "rosebox";
+          description = lib.mdDoc "Default site theme";
+        };
+        front_page = mkOption {
+          type = types.enum [
+            "default"
+            "popular"
+            "all"
+          ];
+          default = "default";
+          example = "popular";
+          description = lib.mdDoc "Default page";
+        };
+        layout = mkOption {
+          type = types.enum [
+            "card"
+            "clean"
+            "compact"
+          ];
+          default = "card";
+          example = "clean";
+          description = lib.mdDoc "Default page layout";
+        };
+        wide = mkOption {
+          type = types.bool;
+          default = false;
+          apply = boolToFormat;
+          description = lib.mdDoc "Enable wide UI by default";
+        };
+        post_sort = mkOption {
+          type = types.enum [
+            "hot"
+            "new"
+            "top"
+            "rising"
+            "controversial"
+          ];
+          default = "hot";
+          example = "controversial";
+          description = lib.mdDoc "Default subreddit post sort";
+        };
+        comment_sort = mkOption {
+          type = types.enum [
+            "confidence"
+            "top"
+            "new"
+            "controversial"
+            "old"
+          ];
+          default = "confidence";
+          example = "controversial";
+          description = lib.mdDoc "Default comment sort";
+        };
+        show_nsfw = mkOption {
+          type = types.bool;
+          default = false;
+          apply = boolToFormat;
+          description = lib.mdDoc "Show NSFW posts by default";
+        };
+        blur_nsfw = mkOption {
+          type = types.bool;
+          default = false;
+          apply = boolToFormat;
+          description = lib.mdDoc "Blur NSFW previews by default";
+        };
+        use_hls = mkOption {
+          type = types.bool;
+          default = false;
+          apply = boolToFormat;
+          description = lib.mdDoc "Use HLS for videos by default";
+        };
+        hide_hls_notification = mkOption {
+          type = types.bool;
+          default = false;
+          apply = boolToFormat;
+          description = lib.mdDoc "Hide notification about possible HLS usage by default";
+        };
+        autoplay_videos  = mkOption {
+          type = types.bool;
+          default = false;
+          apply = boolToFormat;
+          description = lib.mdDoc "Autoplay videos by default";
+        };
+        subscriptions = mkOption {
+          type = with types; listOf str;
+          default = [];
+          example = [ "oddlysatisfying" "AskReddit" ];
+          apply = subs: concatStringsSep "+" subs;
+          description = lib.mdDoc "Subreddits to subcribe to by default";
+        };
+        hide_awards = mkOption {
+          type = types.bool;
+          default = false;
+          apply = boolToFormat;
+          description = lib.mdDoc "Hide awards by default";
+        };
+        disable_visit_reddit_confirmation = mkOption {
+          type = types.bool;
+          default = false;
+          apply = boolToFormat;
+          description = lib.mdDoc "Do not confirm before visiting content on Reddit by default";
+        };
+      };
     };
   };
 
@@ -53,6 +205,7 @@ in
         serviceConfig = {
           DynamicUser = true;
           ExecStart = "${cfg.package}/bin/libreddit ${args}";
+          Environment = "${environment}";
           AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
           Restart = "on-failure";
           RestartSec = "2s";
