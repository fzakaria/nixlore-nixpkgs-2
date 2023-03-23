From: "Isaac van Bakel" <ivb@vanbakel.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redis: fix preStart usage
Date: Thu, 23 Mar 2023 16:56:33 +0000
Message-ID: <222763.patch.d271ab9db0fc@nixpkgs.nixlore.dev>
In-Reply-To: <222763@nixpkgs.nixlore.dev>
References: <222763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222763/commits/d271ab9db0fc3929f4ea3ecb69d2989550bc813e
X-GitHub-Login: ivanbakel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The definition of `ExecStartPre` used for redis is non-composable, and
causes issues if a module tries to define `redis.preStart` (despite the
fact that these definitions can be compatible.)

This uses the approach suggested by
https://github.com/NixOS/nixpkgs/pull/109976
to allow for composing use of `preStart` and `ExecStartPre`, by making
the default value of `ExecStartPre` defined internally a list with
`mkBefore`.
---
 nixos/modules/services/databases/redis.nix | 40 ++++++++++++----------
 1 file changed, 21 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 1464f4487e39..78eeb153ebef 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -344,25 +344,27 @@ in {
 
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/redis-server /var/lib/${redisName name}/redis.conf ${escapeShellArgs conf.extraParams}";
-        ExecStartPre = "+"+pkgs.writeShellScript "${redisName name}-prep-conf" (let
-          redisConfVar = "/var/lib/${redisName name}/redis.conf";
-          redisConfRun = "/run/${redisName name}/nixos.conf";
-          redisConfStore = redisConfig conf.settings;
-        in ''
-          touch "${redisConfVar}" "${redisConfRun}"
-          chown '${conf.user}' "${redisConfVar}" "${redisConfRun}"
-          chmod 0600 "${redisConfVar}" "${redisConfRun}"
-          if [ ! -s ${redisConfVar} ]; then
-            echo 'include "${redisConfRun}"' > "${redisConfVar}"
-          fi
-          echo 'include "${redisConfStore}"' > "${redisConfRun}"
-          ${optionalString (conf.requirePassFile != null) ''
-            {
-              echo -n "requirepass "
-              cat ${escapeShellArg conf.requirePassFile}
-            } >> "${redisConfRun}"
-          ''}
-        '');
+        ExecStartPre = lib.mkBefore [
+          ("+"+pkgs.writeShellScript "${redisName name}-prep-conf" (let
+            redisConfVar = "/var/lib/${redisName name}/redis.conf";
+            redisConfRun = "/run/${redisName name}/nixos.conf";
+            redisConfStore = redisConfig conf.settings;
+          in ''
+            touch "${redisConfVar}" "${redisConfRun}"
+            chown '${conf.user}' "${redisConfVar}" "${redisConfRun}"
+            chmod 0600 "${redisConfVar}" "${redisConfRun}"
+            if [ ! -s ${redisConfVar} ]; then
+              echo 'include "${redisConfRun}"' > "${redisConfVar}"
+            fi
+            echo 'include "${redisConfStore}"' > "${redisConfRun}"
+            ${optionalString (conf.requirePassFile != null) ''
+              {
+                echo -n "requirepass "
+                cat ${escapeShellArg conf.requirePassFile}
+              } >> "${redisConfRun}"
+            ''}
+          ''))
+        ];
         Type = "notify";
         # User and group
         User = conf.user;
