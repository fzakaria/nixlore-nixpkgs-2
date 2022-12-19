From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add option to enable lua support
Date: Mon, 19 Dec 2022 07:49:48 +0000
Message-ID: <206816.patch.7e82c26d3f6d@nixpkgs.nixlore.dev>
In-Reply-To: <206816@nixpkgs.nixlore.dev>
References: <206816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206816/commits/7e82c26d3f6d0d645c51c00257c3b29d7f8df384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 85c76ed59d66..5a8e121aebae 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -200,6 +200,18 @@ let
                                           max_size=${cfg.proxyCache.maxSize};
       ''}
 
+      ${let
+        # TODO: can luaEnv.pkgs.libLua.genLuaPathAbsStr be used when lib paths are added to luaPathList?
+        genLuaPath = drv: lib.concatMapStringsSep ";" (x: "${drv}/${x}") [
+          "lib/lua/${luaEnv.luaversion}/?.lua"
+          "lib/lua/?.lua" # for openresty
+        ];
+        luaEnv = pkgs.luajit_openresty.withPackages (p: with p; [ lua-resty-core ] ++ cfg.lua-module.extraLuaPackages p);
+      in optionalString cfg.lua-module.enable ''
+        lua_package_path '${genLuaPath luaEnv};';
+        lua_ssl_trusted_certificate /etc/ssl/certs/ca-certificates.crt;
+      ''}
+
       ${cfg.commonHttpConfig}
 
       ${vhosts}
@@ -781,6 +793,23 @@ in
         description = lib.mdDoc "Configure proxy cache";
       };
 
+      lua-module = mkOption {
+        type = types.submodule {
+          options = {
+            enable = mkEnableOption (lib.mdDoc "Enable the lua module");
+
+            extraLuaPackages = mkOption {
+              type = with types; functionTo (listOf package);
+              default = p: [ ];
+              example = p: with p; [ lua-resty-http lua-resty-jwt lua-resty-openidc lua-resty-openssl lua-resty-session ];
+              description = lib.mdDoc "Extra lua packages to add to lua_package_path";
+            };
+          };
+        };
+        description = lib.mdDoc "Configure nginx lua module.";
+        default = {};
+      };
+
       resolver = mkOption {
         type = types.submodule {
           options = {
@@ -954,6 +983,8 @@ in
       groups = config.users.groups;
     }) dependentCertNames;
 
+    services.nginx.additionalModules = lib.optional cfg.lua-module.enable (pkgs.nginxModules.override { luajit = pkgs.luajit_openresty; }).lua;
+
     systemd.services.nginx = {
       description = "Nginx Web Server";
       wantedBy = [ "multi-user.target" ];
