From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/mattermost: silence startup warnings from chmod/chown; improve API
Date: Mon, 12 Apr 2021 01:34:19 +0000
Message-ID: <119200.patch.dd7b5abbbe4a@nixpkgs.nixlore.dev>
In-Reply-To: <119200@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200/commits/dd7b5abbbe4a307042bd2a5e12075db5b7098641
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mattermost.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index 9a509d84048a..8154457904c1 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -29,8 +29,7 @@ let
   '';
 
   mattermostPluginDerivations = with pkgs;
-    if cfg.plugins == null then null
-    else map (plugin: stdenv.mkDerivation {
+    map (plugin: stdenv.mkDerivation {
       name = "mattermost-plugin";
       installPhase = ''
         mkdir -p $out/share
@@ -44,7 +43,7 @@ let
     }) cfg.plugins;
 
   mattermostPlugins = with pkgs;
-    if mattermostPluginDerivations == null then null
+    if mattermostPluginDerivations == [] then null
     else stdenv.mkDerivation {
       name = "${cfg.package.name}-plugins";
       nativeBuildInputs = [
@@ -177,8 +176,8 @@ in
       };
 
       plugins = mkOption {
-        type = types.nullOr (types.listOf (types.oneOf [types.path types.package]));
-        default = null;
+        type = types.listOf (types.oneOf [types.path types.package]);
+        default = [];
         example = "[ ./com.github.moussetc.mattermost.plugin.giphy-2.0.0.tar.gz ]";
         description = ''
           Plugins to add to the configuration. Overrides any installed if non-null.
@@ -306,11 +305,11 @@ in
           rm -f ${cfg.statePath}/config/config.json
           echo "$new_config" > ${cfg.statePath}/config/config.json
         '' + lib.optionalString cfg.localDatabaseCreate (createDb {}) + ''
-          find . -maxdepth 1 -not -name data -not -name . -exec chown ${cfg.user}:${cfg.group} -R {} \;
-          find . -maxdepth 1 -not -name data -not -name . -exec chmod u+rw,g+r,o-rwx -R {} \;
-
-          # Don't change permissions recursively on the data and current directory.
+          # Don't change permissions recursively on the data, current, and symlinked directories (see ln -sf command above).
           # This dramatically increases startup times for installations with a lot of files.
+          find . -maxdepth 1 -not -name data -not -name client -not -name templates -not -name i18n -not -name fonts -not -name bin -not -name . \
+            -exec chown ${cfg.user}:${cfg.group} -R {} \; -exec chmod u+rw,g+r,o-rwx -R {} \;
+
           chown ${cfg.user}:${cfg.group} ${cfg.statePath}/data .
           chmod u+rw,g+r,o-rwx ${cfg.statePath}/data .
         '';
