From: "Valentin Conrad" <nivadis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update nextcloud.nix
Date: Fri, 08 Oct 2021 20:53:24 +0000
Message-ID: <141018.patch.d99d74ecc709@nixpkgs.nixlore.dev>
In-Reply-To: <141018@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018/commits/d99d74ecc709f41f985da9db3ea9d492519e20ce
X-GitHub-Login: nivadis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change to enum
---
 nixos/modules/services/web-apps/nextcloud.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 678ea948ad70..5be181e5b205 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -85,9 +85,9 @@ in {
       description = "Log level value between 0 (DEBUG) and 4 (FATAL).";
     };
     logType = mkOption {
-      type = types.str;
+      type = types.enum [ "syslog" "file" "systemd" "errorlog" ];
       default = "syslog";
-      description = "log driver used, could be errorlog, file, syslog or systemd";
+      description = "Log driver used for nextcloud logging. Possible options: errorlog, file, syslog or systemd (see https://docs.nextcloud.com/server/latest/admin_manual/configuration_server/logging_configuration.html).";
     };
     https = mkOption {
       type = types.bool;
