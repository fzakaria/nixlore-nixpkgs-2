From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-occ: replace sudo with su
Date: Wed, 03 Mar 2021 09:49:19 +0000
Message-ID: <114966.patch.a4aba3a769ff@nixpkgs.nixlore.dev>
In-Reply-To: <114966@nixpkgs.nixlore.dev>
References: <114966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114966/commits/a4aba3a769ffeeef9af953153251aaf0530be4ea
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index de1c67235f49..db35b578b7c0 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -33,14 +33,14 @@ let
   occ = pkgs.writeScriptBin "nextcloud-occ" ''
     #! ${pkgs.runtimeShell}
     cd ${cfg.package}
-    sudo=exec
+    NEXTCLOUD_CONFIG_DIR="${cfg.home}/config"
+
+    cmd="${phpPackage}/bin/php occ $@"
     if [[ "$USER" != nextcloud ]]; then
-      sudo='exec /run/wrappers/bin/sudo -u nextcloud --preserve-env=NEXTCLOUD_CONFIG_DIR --preserve-env=OC_PASS'
+      su -c "$cmd" nextcloud
+    else
+      $cmd
     fi
-    export NEXTCLOUD_CONFIG_DIR="${cfg.home}/config"
-    $sudo \
-      ${phpPackage}/bin/php \
-      occ "$@"
   '';
 
   inherit (config.system) stateVersion;
