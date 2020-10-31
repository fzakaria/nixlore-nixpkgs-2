From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/murmur: add iniPath, config options
Date: Sat, 31 Oct 2020 12:00:26 +0000
Message-ID: <102224.patch.cdd4ab07f6d1@nixpkgs.nixlore.dev>
In-Reply-To: <102224@nixpkgs.nixlore.dev>
References: <102224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102224/commits/cdd4ab07f6d1e7199d4101f60d69b50f4db81e57
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because I want to provide murmur.ini with NixOps's deployment.keys to
keep the password out of /nix/store.
---
 nixos/modules/services/networking/murmur.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index c6e5649ec479..a4357dd41527 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -59,6 +59,18 @@ in
         description = "If enabled, start the Murmur Mumble server.";
       };
 
+      config = mkOption {
+        type = types.str;
+        default = lib.readFile configFile;
+        description = "Contents of the murmur.ini config file";
+      };
+
+      iniPath = mkOption {
+        type = types.str;
+        default = "";
+        description = "-ini argument to pass to murmurd";
+      };
+
       autobanAttempts = mkOption {
         type = types.int;
         default = 10;
@@ -299,12 +311,15 @@ in
         Type = if forking then "forking" else "simple";
         PIDFile = mkIf forking "/run/murmur/murmurd.pid";
         EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
-        ExecStart = "${pkgs.murmur}/bin/murmurd -ini /run/murmur/murmurd.ini";
         Restart = "always";
         RuntimeDirectory = "murmur";
         RuntimeDirectoryMode = "0700";
         User = "murmur";
         Group = "murmur";
+        ExecStart = ''
+          ${pkgs.murmur}/bin/murmurd -ini \
+            ${if cfg.iniPath != "" then cfg.iniPath else configFile}
+        '';
       };
     };
   };
