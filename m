From: "Marek Beyer" <101728675+mbey-mw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nginx: add systemd-tmpfiles exclusion of temporary directories
Date: Thu, 28 Sep 2023 12:14:36 +0000
Message-ID: <257828.patch.ea1eb4ee0fa4@nixpkgs.nixlore.dev>
In-Reply-To: <257828@nixpkgs.nixlore.dev>
References: <257828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257828/commits/ea1eb4ee0fa44dd4cd37e8ece2634370d1c2b0d2
X-GitHub-Login: mbey-mw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Directories used by nginx in the tmp path are only created upon startup and
must not be deleted while nginx is running.
---
 nixos/modules/services/web-servers/nginx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 62e0a8940e2c..955d6e19064e 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1340,6 +1340,11 @@ in
       nginx.gid = config.ids.gids.nginx;
     };
 
+    # do not delete the default temp directories created upon nginx startup
+    systemd.tmpfiles.rules = [
+      "X /tmp/systemd-private-%b-nginx.service-*/tmp/nginx_*"
+    ];
+
     services.logrotate.settings.nginx = mapAttrs (_: mkDefault) {
       files = "/var/log/nginx/*.log";
       frequency = "weekly";
