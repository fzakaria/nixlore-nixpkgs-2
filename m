From: "Parthiv Seetharaman" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/seafile: add optional seafdav service
Date: Sat, 25 Dec 2021 08:12:52 +0000
Message-ID: <152069.patch.aee3050e6a21@nixpkgs.nixlore.dev>
In-Reply-To: <152069@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069/commits/aee3050e6a21ce5bc9776f8be037ed1ab9edef5f
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/seafile.nix | 67 +++++++++++++++++++
 nixos/tests/seafile.nix                       |  9 +++
 2 files changed, 76 insertions(+)

diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
index 2839ffb60a1f..1bfce315095d 100644
--- a/nixos/modules/services/networking/seafile.nix
+++ b/nixos/modules/services/networking/seafile.nix
@@ -8,6 +8,10 @@ let
 
   seafileConf = settingsFormat.generate "seafile.conf" cfg.seafileSettings;
 
+  seafdavConf = settingsFormat.generate "seafdav.conf" {
+    WEBDAV = cfg.seafdavSettings;
+  };
+
   seahubSettings = pkgs.writeText "seahub_settings.py" ''
     FILE_SERVER_ROOT = '${cfg.ccnetSettings.General.SERVICE_URL}/seafhttp'
     DATABASES = {
@@ -93,6 +97,37 @@ in {
       '';
     };
 
+    seafdavSettings = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          enabled = mkEnableOption "seafdav server to access seafile through webdav";
+          port = mkOption {
+            type = types.port;
+            default = 6001;
+            description = ''
+              The tcp port used by seafdav.
+            '';
+          };
+          share_name = mkOption {
+            type = types.str;
+            default = "/";
+            description = ''
+              The location of the seafile webdav share.
+              This could be set to the location of a reverse proxy for seafdav.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Configuration for seafdav set under the WEBDAV section, see
+        <link xlink:href="https://manual.seafile.com/extension/webdav/"/>
+        for supported values.
+      '';
+    };
+
     workers = mkOption {
       type = types.int;
       default = 4;
@@ -282,6 +317,38 @@ in {
           fi
         '';
       };
+
+      seafdav = mkIf cfg.seafdavSettings.enabled {
+        description = "seafdav Server for WebDAV access to seafile";
+        wantedBy = [ "seafile.target" ];
+        partOf = [ "seafile.target" ];
+        after = [ "network.target" "seaf-server.service" ];
+        requires = [ "seaf-server" ];
+        restartTriggers = [ seafdavConf ];
+        environment = {
+          PYTHONPATH = "/etc/seafile"; # seafdav imports seahub_settings.py
+          SEAFDAV_CONF = seafdavConf;
+          CCNET_CONF_DIR = ccnetDir;
+          SEAFILE_CONF_DIR = dataDir;
+          SEAFILE_CENTRAL_CONF_DIR = "/etc/seafile";
+          SEAFILE_RPC_PIPE_PATH = "/run/seafile";
+        };
+        serviceConfig = securityOptions // {
+          User = "seafile";
+          Group = "seafile";
+          DynamicUser = true;
+          RuntimeDirectory = "seafile";
+          StateDirectory = "seafile";
+          LogsDirectory = "seafile";
+          ExecStart = ''
+            ${pkgs.seafdav}/bin/wsgidav \
+              --root=/ \
+              --server=gunicorn \
+              --log-file=/var/log/seafile/seafdav.log \
+              --port=${toString cfg.seafdavSettings.port}
+          '';
+        };
+      };
     };
   };
 }
diff --git a/nixos/tests/seafile.nix b/nixos/tests/seafile.nix
index 6eec8b1fbe55..b23e85af3b0c 100644
--- a/nixos/tests/seafile.nix
+++ b/nixos/tests/seafile.nix
@@ -16,11 +16,16 @@ import ./make-test-python.nix ({ pkgs, ... }:
           ccnetSettings.General.SERVICE_URL = "http://server";
           adminEmail = "admin@example.com";
           initialAdminPassword = "seafile_password";
+          seafdavSettings = {
+            enabled = true;
+            share_name = "/seafdav";
+          };
         };
         services.nginx = {
           enable = true;
           virtualHosts."server" = {
             locations."/".proxyPass = "http://unix:/run/seahub/gunicorn.sock";
+            locations."/seafdav".proxyPass = "http://127.0.0.1:6001";
             locations."/seafhttp" = {
               proxyPass = "http://127.0.0.1:8082";
               extraConfig = ''
@@ -50,6 +55,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
 
       with subtest("start seahub"):
           server.wait_for_unit("seahub.service")
+          server.wait_for_unit("seafdav.service")
           server.wait_for_unit("nginx.service")
           server.wait_for_file("/run/seahub/gunicorn.sock")
 
@@ -117,5 +123,8 @@ import ./make-test-python.nix ({ pkgs, ... }:
           client2.succeed("ls -la test01 >&2")
 
           client2.succeed('[ `cat test01/first_file` = "bla" ]')
+
+      with subtest("seafdav query"):
+          client1.succeed("curl --anyauth --user 'admin@example.com:seafile_password' http://server/seafdav | grep 'Authenticated user' >&2")
     '';
   })
