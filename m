From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add script to create groups
Date: Tue, 15 Mar 2022 09:24:05 +0000
Message-ID: <164235.patch.caadac3b53ab@nixpkgs.nixlore.dev>
In-Reply-To: <164235@nixpkgs.nixlore.dev>
References: <164235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164235/commits/caadac3b53ab697c04d735c3823714e737a1af6c
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/minio.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
index 11251fe4b954..f2ba254373b4 100644
--- a/nixos/modules/services/web-servers/minio.nix
+++ b/nixos/modules/services/web-servers/minio.nix
@@ -217,19 +217,13 @@ in {
             EnvironmentFile = config.services.minio.rootCredentialsFile;
           };
 
-          # TODO
-          # environment = {
-          #   USER_SECRET_KEY_PATH = value.secret-key-path;
-          #   POLICY_NAME = value.policy;
-          # };
-          # script = ''
-          #   set -e
-          #   CONFIG_DIR=$RUNTIME_DIRECTORY
-          #   export USER_SECRET_KEY=$(<"$USER_SECRET_KEY_PATH")
-          #   mc --config-dir "$CONFIG_DIR" config host add minio http://localhost:9000 "$MINIO_ROOT_USER" "$MINIO_ROOT_PASSWORD"
-          #   mc --config-dir "$CONFIG_DIR" admin user add minio "${name}" "$USER_SECRET_KEY"
-          #   mc --config-dir "$CONFIG_DIR" admin policy set minio "$POLICY_NAME" user="${name}"
-          # '';
+          script = ''
+            set -e
+            CONFIG_DIR=$RUNTIME_DIRECTORY
+            mc --config-dir "$CONFIG_DIR" config host add minio http://localhost:9000 "$MINIO_ROOT_USER" "$MINIO_ROOT_PASSWORD"
+            mc --config-dir "$CONFIG_DIR" admin group add minio "${name}" ${toString value.members}
+          '';
+
         })) cfg.ensureGroups //
 
       mapAttrs' (name: value:
