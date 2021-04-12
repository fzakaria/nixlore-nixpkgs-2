From: "Hedtke, Moritz" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Small fixups
Date: Mon, 12 Apr 2021 20:34:53 +0000
Message-ID: <119262.patch.99956a031714@nixpkgs.nixlore.dev>
In-Reply-To: <119262@nixpkgs.nixlore.dev>
References: <119262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119262/commits/99956a031714e84cf68df7633a7cc8c2440208c4
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hedtke, Moritz <Moritz.Hedtke@t-online.de>
---
 nixos/modules/services/web-apps/peertube.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 7971d3d54a92..033148db59e9 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -291,7 +291,7 @@ in {
           #!/bin/sh
           umask 077
           cat > /var/lib/peertube/config/local.yaml <<EOF
-          ${lib.optionalString ((!cfg.database.createLocally) && (cfg.database.passwordFile != null)) ''
+          ${lib.optionalString (cfg.database.passwordFile != null) ''
           database:
             password: '$(cat ${cfg.database.passwordFile})'
           ''}
@@ -322,7 +322,7 @@ in {
         # Environment
         EnvironmentFile = cfg.serviceEnvironmentFile;
         # Sandboxing
-        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" "AF_NETLINK" ];
+        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
         MemoryDenyWriteExecute = false;
         # System Call Filtering
         SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @privileged @raw-io @reboot @setuid @swap";
@@ -338,7 +338,7 @@ in {
         enable = true;
       })
       (lib.mkIf (cfg.redis.createLocally && cfg.settings.redis.socket != null) {
-        unixSocket = "/run/redis/redis.sock";
+        unixSocket = cfg.settings.redis.socket;
         unixSocketPerm = 770;
       })
     ];
