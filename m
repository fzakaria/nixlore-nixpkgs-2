From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python37Packages.fastapi: 0.54.1 -> 0.55.1
Date: Fri, 26 Jun 2020 10:19:50 +0000
Message-ID: <91587.patch.26269912cfc3@nixpkgs.nixlore.dev>
In-Reply-To: <91587@nixpkgs.nixlore.dev>
References: <91587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91587/commits/26269912cfc3431fea2acc47ce7bd5c8be47c9bd
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix   | 20 ++++++++++---------
 .../python-modules/fastapi/default.nix        |  4 ++--
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 60fb3d5d6d44..a286e8cbf1b2 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -47,16 +47,16 @@ in
 
   config = mkIf config.services.searx.enable {
 
-    users.users.searx =
-      { uid = config.ids.uids.searx;
-        description = "Searx user";
-        createHome = true;
-        home = "/var/lib/searx";
-      };
+   users.users.searx = {
+      uid = config.ids.uids.searx;
+      description = "Searx user";
+      createHome = true;
+      home = "/var/lib/searx";
+    };
 
-    users.groups.searx =
-      { gid = config.ids.gids.searx;
-      };
+    users.groups.searx = {
+        gid = config.ids.gids.searx;
+    };
 
     systemd.services.searx =
       {
@@ -66,6 +66,8 @@ in
         serviceConfig = {
           User = "searx";
           ExecStart = "${cfg.package}/bin/searx-run";
+          # Allow running the service on priviledged ports.
+          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
         };
       } // (optionalAttrs (configFile != null) {
         environment.SEARX_SETTINGS_PATH = configFile;
diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 3513f57cdbe5..32ebd6a0307d 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "fastapi";
-  version = "0.54.1";
+  version = "0.55.1";
   format = "flit";
   disabled = !isPy3k;
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "tiangolo";
     repo = "fastapi";
     rev = version;
-    sha256 = "0k0lss8x6lzf0szcli48v28r269fsx1jdkr9q78liz47dz5x03d8";
+    sha256 = "1515nhwari48v0angyl5z3cfpvwn4al2nvqh0cjd9xgxzvm310s8";
   };
 
   postPatch = ''
