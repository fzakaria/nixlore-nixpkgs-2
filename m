From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/borgbackup: Put excludes file path in job wrapper script
Date: Wed, 30 Dec 2020 04:36:34 +0000
Message-ID: <107938.patch.f2d7a78c2b21@nixpkgs.nixlore.dev>
In-Reply-To: <107938@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938/commits/f2d7a78c2b21e73c4f4ae1c8d0665d478da9285c
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it simpler to get the path of the generated excludes
file. Just cat the wrapper script.
---
 nixos/modules/services/backup/borgbackup.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index b2147c1bbfc9..1cf3fd6b83c4 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -47,7 +47,7 @@ let
       ${optionalString (cfg.dumpCommand != null) ''${escapeShellArg cfg.dumpCommand} | \''}
       borg create $extraArgs \
         --compression ${cfg.compression} \
-        --exclude-from ${mkExcludeFile cfg} \
+        --exclude-from "$excludeFile" \
         $extraCreateArgs \
         "::$archiveName$archiveSuffix" \
         ${if cfg.paths == null then "-" else escapeShellArgs cfg.paths}
@@ -95,13 +95,17 @@ let
           ++ optional (isLocalPath cfg.repo) cfg.repo;
         PrivateTmp = cfg.privateTmp;
       };
-      environment = {
-        BORG_REPO = cfg.repo;
+      environment = mkBorgEnvironment cfg // {
         inherit (cfg) extraArgs extraInitArgs extraCreateArgs extraPruneArgs;
-      } // (mkPassEnv cfg) // cfg.environment;
+      };
       inherit (cfg) startAt;
     };
 
+  mkBorgEnvironment = cfg: {
+      BORG_REPO = cfg.repo;
+      excludeFile = mkExcludeFile cfg;
+    } // mkPassEnv cfg // cfg.environment;
+
   # utility function around makeWrapper
   mkWrapperDrv = {
       original, name, set ? {}
@@ -116,7 +120,7 @@ let
   mkBorgWrapper = name: cfg: mkWrapperDrv {
     original = "${pkgs.borgbackup}/bin/borg";
     name = "borg-job-${name}";
-    set = { BORG_REPO = cfg.repo; } // (mkPassEnv cfg) // cfg.environment;
+    set = mkBorgEnvironment cfg;
   };
 
   # Paths listed in ReadWritePaths must exist before service is started
