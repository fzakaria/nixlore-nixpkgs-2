From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Sat, 25 Nov 2023 18:35:40 +0000
Message-ID: <181145.rc1405197055@nixpkgs.nixlore.dev>
In-Reply-To: <181145.patch.0f3c07d6d749@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev> <181145.patch.0f3c07d6d749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#discussion_r1405197055
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/realmd.nix b/nixos/modules/services/admin/realmd.nix
> @@ -0,0 +1,49 @@
> [...]
> +      '';
> +    };
> +
> +    configText = mkOption {
> +      type = types.lines;
> +      default = "";
> +      description = "The verbatim contents of config file /etc/realmd.conf";
> +    };

I recommend you to use [RFC0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) to have structural settings instead of stringly config text:

```diff
   pkg = pkgs.realmd;
   cfg = config.services.realmd;
+
+  settingsFormat = pkgs.formats.ini { };
+  configFile = settingsFormat.generate "realmd.conf" cfg.settings;
 in
 {
   options.services.realmd = {
@@ -18,8 +24,14 @@ in
     };
 
-    configText = mkOption {
+    settings = mkOption {
-      type = types.lines;
-      default = "";
+      type = lib.types.submodule { freeformType = settingsFormat.type; };
+      default = { };
+      example = {
+        users = {
+          default-home = "/home/%U";
+          default-shell = "${pkgs.bash}/bin/bash";
+        };
+      };
       description = "The verbatim contents of config file /etc/realmd.conf";
     };
   };
@@ -41,9 +53,6 @@ in
       };
     };
 
-    environment.etc."realmd.conf" = {
-      target = "realmd.conf";
-      source = pkgs.writeText "realmd.conf" "${cfg.configText}";
-    };
+    environment.etc."realmd.conf".source = configFile;
   };
 }
```

What do you think?
