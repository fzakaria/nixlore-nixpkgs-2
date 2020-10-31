From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! nixos/murmur: add user, group options
Date: Sat, 31 Oct 2020 12:00:28 +0000
Message-ID: <102224.patch.b233ab1bfa9b@nixpkgs.nixlore.dev>
In-Reply-To: <102224@nixpkgs.nixlore.dev>
References: <102224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102224/commits/b233ab1bfa9becc8d1a132dbb99abcfec9aae3d4
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/murmur.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 1e30e177b36f..033a6980b67c 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -67,7 +67,7 @@ in
 
       iniPath = mkOption {
         type = types.str;
-        default = "";
+        default = "/run/murmur/murmur.ini";
         description = "-ini argument to pass to murmurd";
       };
 
@@ -79,7 +79,7 @@ in
 
       group = mkOption {
         type = types.str;
-        default = "";
+        default = "murmur";
         description = "Group to run murmurd as";
       };
 
@@ -329,8 +329,7 @@ in
         User      = cfg.user;
         Group     = cfg.group;
         ExecStart = ''
-          ${pkgs.murmur}/bin/murmurd -ini \
-            ${if cfg.iniPath != "" then cfg.iniPath else configFile}
+          ${pkgs.murmur}/bin/murmurd -ini ${cfg.iniPath}
         '';
       };
     };
