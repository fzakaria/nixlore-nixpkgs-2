From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nginx: avoid unnecessary multiline strings
Date: Thu, 14 Jul 2022 13:26:58 +0000
Message-ID: <181478.patch.dbc550f7c2ef@nixpkgs.nixlore.dev>
In-Reply-To: <181478@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478/commits/dbc550f7c2ef1d31ea3dad6a9eb588cee6a3be40
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Roman Volosatovs <rvolosatovs@riseup.net>
---
 .../services/web-servers/nginx/default.nix    | 24 +++++--------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e58609c7b1f4..0bab290b8a86 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -406,42 +406,32 @@ in
       recommendedTlsSettings = mkOption {
         default = false;
         type = types.bool;
-        description = lib.mdDoc ''
-          Enable recommended TLS settings.
-        '';
+        description = lib.mdDoc "Enable recommended TLS settings.";
       };
 
       recommendedOptimisation = mkOption {
         default = false;
         type = types.bool;
-        description = lib.mdDoc ''
-          Enable recommended optimisation settings.
-        '';
+        description = lib.mdDoc "Enable recommended optimisation settings.";
       };
 
       recommendedGzipSettings = mkOption {
         default = false;
         type = types.bool;
-        description = lib.mdDoc ''
-          Enable recommended gzip settings.
-        '';
+        description = lib.mdDoc "Enable recommended gzip settings.";
       };
 
       recommendedProxySettings = mkOption {
         default = false;
         type = types.bool;
-        description = lib.mdDoc ''
-          Whether to enable recommended proxy settings if a vhost does not specify the option manually.
-        '';
+        description = lib.mdDoc "Whether to enable recommended proxy settings if a vhost does not specify the option manually.";
       };
 
       proxyTimeout = mkOption {
         type = types.str;
         default = "60s";
         example = "20s";
-        description = lib.mdDoc ''
-          Change the proxy related timeouts in recommendedProxySettings.
-        '';
+        description = lib.mdDoc "Change the proxy related timeouts in recommendedProxySettings.";
       };
 
       defaultListenAddresses = mkOption {
@@ -449,9 +439,7 @@ in
         default = [ "0.0.0.0" ] ++ optional enableIPv6 "[::0]";
         defaultText = literalExpression ''[ "0.0.0.0" ] ++ lib.optional config.networking.enableIPv6 "[::0]"'';
         example = literalExpression ''[ "10.0.0.12" "[2002:a00:1::]" ]'';
-        description = lib.mdDoc ''
-          If vhosts do not specify listenAddresses, use these addresses by default.
-        '';
+        description = lib.mdDoc "If vhosts do not specify listenAddresses, use these addresses by default.";
       };
 
       package = mkOption {
