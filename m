From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/murmur: add user, group options
Date: Sat, 31 Oct 2020 12:00:27 +0000
Message-ID: <102224.patch.c8201c412730@nixpkgs.nixlore.dev>
In-Reply-To: <102224@nixpkgs.nixlore.dev>
References: <102224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102224/commits/c8201c41273091d03635daa9db8fbf189f14ff8e
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/murmur.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index a4357dd41527..1e30e177b36f 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -71,6 +71,18 @@ in
         description = "-ini argument to pass to murmurd";
       };
 
+      user = mkOption {
+        type = types.str;
+        default = "murmur";
+        description = "User to run murmurd as";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "";
+        description = "Group to run murmurd as";
+      };
+
       autobanAttempts = mkOption {
         type = types.int;
         default = 10;
@@ -314,8 +326,8 @@ in
         Restart = "always";
         RuntimeDirectory = "murmur";
         RuntimeDirectoryMode = "0700";
-        User = "murmur";
-        Group = "murmur";
+        User      = cfg.user;
+        Group     = cfg.group;
         ExecStart = ''
           ${pkgs.murmur}/bin/murmurd -ini \
             ${if cfg.iniPath != "" then cfg.iniPath else configFile}
