From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add prependConfig option
Date: Fri, 17 Feb 2023 17:22:03 +0000
Message-ID: <216829.patch.5b64bfdfb5eb@nixpkgs.nixlore.dev>
In-Reply-To: <216829@nixpkgs.nixlore.dev>
References: <216829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216829/commits/5b64bfdfb5eb5a580951aa0f9021e285d8f15514
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nginx allows us to load dynamic modules, however the `load_module` directive
must be close to the top of the config so that dependent directives can be
processed correctly.

This change adds a `prependConfig` option which reflects the function of the
existing `appendConfig` option. A new option is neccessary because the `config`
option is mutually exclusive with some other options which users may not want to
reimplement.

Note that it is currently possible to get around this using something like:

```
logError = ''stderr
load_module /path/to/shared/object.so'';
```

However this is clunky and may be prone to breaking in the future.
---
 .../modules/services/web-servers/nginx/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index bc5b4be51098..cb2f45d6e021 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -131,6 +131,7 @@ let
     pid /run/nginx/nginx.pid;
     error_log ${cfg.logError};
     daemon off;
+    ${cfg.prependConfig}
 
     ${cfg.config}
 
@@ -594,6 +595,19 @@ in
         '';
       };
 
+      prependConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = lib.mdDoc ''
+          Configuration lines prepended to the generated Nginx configuration
+          file. Allows insertion of configuration that must appear before
+          other directives.
+        '';
+        example = ''
+          load_module /path/to/dynamic/module.so
+        '';
+      };
+
       appendConfig = mkOption {
         type = types.lines;
         default = "";
