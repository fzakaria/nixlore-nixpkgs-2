From: "Felix Tenley" <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/etebase-server: add missing static directory setup
Date: Sun, 21 Feb 2021 15:16:29 +0000
Message-ID: <113918.patch.290fcdfea8ca@nixpkgs.nixlore.dev>
In-Reply-To: <113918@nixpkgs.nixlore.dev>
References: <113918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113918/commits/290fcdfea8ca50bc047dde2127e755fd53c6ec4b
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/etebase-server.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
index 35da50518661..31e0952b5b98 100644
--- a/nixos/modules/services/misc/etebase-server.nix
+++ b/nixos/modules/services/misc/etebase-server.nix
@@ -94,6 +94,12 @@ in
                   used as django's SECRET_KEY.
                 '';
               };
+              static_root = mkOption {
+                type = types.str;
+                default = "${cfg.dataDir}/static";
+                defaultText = "\${config.services.etebase-server.dataDir}/static";
+                description = "The directory for static files.";
+              };
               media_root = mkOption {
                 type = types.str;
                 default = "${cfg.dataDir}/media";
@@ -180,13 +186,14 @@ in
       };
       environment = {
         PYTHONPATH = "${pythonEnv}/${pkgs.python3.sitePackages}";
-        ETEBASE_EASY_CONFIG_PATH = "${configIni}";
+        ETEBASE_EASY_CONFIG_PATH = configIni;
       };
       preStart = ''
         # Auto-migrate on first run or if the package has changed
         versionFile="${cfg.dataDir}/src-version"
         if [[ $(cat "$versionFile" 2>/dev/null) != ${pkgs.etebase-server} ]]; then
           ${pythonEnv}/bin/etebase-server migrate
+          ${pythonEnv}/bin/etebase-server collectstatic
           echo ${pkgs.etebase-server} > "$versionFile"
         fi
       '';
