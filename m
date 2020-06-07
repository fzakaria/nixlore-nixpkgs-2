From: "Jake Stanger" <mail@jstanger.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/pterodactyl-panel: fix using wrong package name
Date: Sun, 07 Jun 2020 17:22:46 +0000
Message-ID: <89753.patch.839a5a4d10da@nixpkgs.nixlore.dev>
In-Reply-To: <89753@nixpkgs.nixlore.dev>
References: <89753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89753/commits/839a5a4d10da393b4f319d5281d3f9bf864871d8
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/pterodactyl-panel.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/games/pterodactyl-panel.nix b/nixos/modules/services/games/pterodactyl-panel.nix
index 5110083a6156..62e4bef187db 100644
--- a/nixos/modules/services/games/pterodactyl-panel.nix
+++ b/nixos/modules/services/games/pterodactyl-panel.nix
@@ -130,7 +130,7 @@ in {
             timezone = mkOption {
               type = types.str;
               description = "The IANA timezone database name";
-              default = config.time.timeZone;
+              default = toString config.time.timeZone;
               example = "Europe/London";
             };
 
@@ -447,17 +447,17 @@ in {
         mkdir -p ${panelDir + "/bootstrap/cache"}
 
         # TODO: Check if this is necessary
-        cp -r ${pkgs.pterodactylPanel}/public ${panelDir}
+        cp -r ${pkgs.pterodactyl-panel}/public ${panelDir}
 
-        ln -sfn ${pkgs.pterodactylPanel}/vendor ${panelDir}/vendor
-        ln -sf ${pkgs.pterodactylPanel}/bootstrap/app.php ${panelDir}/bootstrap/app.php
-        cp ${pkgs.pterodactylPanel}/artisan ${panelDir}/artisan
+        ln -sfn ${pkgs.pterodactyl-panel}/vendor ${panelDir}/vendor
+        ln -sf ${pkgs.pterodactyl-panel}/bootstrap/app.php ${panelDir}/bootstrap/app.php
+        cp ${pkgs.pterodactyl-panel}/artisan ${panelDir}/artisan
 
         # Copy the example .env filw
         # This will contain the environment variables that are not configured, such as the app key.
         if [ ! -f ${panelDir}/.env ]; then
           echo "Creating .env file"
-          cp ${pkgs.pterodactylPanel}/.env.example ${panelDir}/.env
+          cp ${pkgs.pterodactyl-panel}/.env.example ${panelDir}/.env
         fi
 
         # From the docs:
