From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Sun, 30 Apr 2023 13:26:15 +0000
Message-ID: <226088.rc1181231650@nixpkgs.nixlore.dev>
In-Reply-To: <226088.patch.32866f8d5897@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev> <226088.patch.32866f8d5897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#discussion_r1181231650
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -54,10 +49,12 @@ let
> [...]
> -    new_cfg=$(printf '%s\n' "$old_cfg" | ${pkgs.jq}/bin/jq -c '. * {
> +    new_cfg=$(printf '%s\n' "$old_cfg" | ${pkgs.jq}/bin/jq -c '. * ${builtins.toJSON cfg.settings} * {
>          "devices": (${builtins.toJSON devices}${optionalString (cfg.devices == {} || ! cfg.overrideDevices) " + .devices"}),
>          "folders": (${builtins.toJSON folders}${optionalString (cfg.folders == {} || ! cfg.overrideFolders) " + .folders"})
> -    } * ${builtins.toJSON cfg.extraOptions}')
> +    }')
> +
> +    echo "$new_cfg" | ${pkgs.jq}/bin/jq .

I think the JSON should be shell escaped properly because it might contain `'`. Like so:

```diff
diff --git a/syncthing.nix b/syncthing.nix
index 878969c..1fdda50 100644
--- a/syncthing.nix
+++ b/syncthing.nix
@@ -1,9 +1,7 @@
-    old_cfg=$(curl ${cfg.guiAddress}/rest/config)
+    old_cfg=$(curl -fs ${cfg.guiAddress}/rest/config)
 
     # generate the new config by merging with the NixOS config options
-    new_cfg=$(printf '%s\n' "$old_cfg" | ${pkgs.jq}/bin/jq -c '. * ${builtins.toJSON cfg.settings} * {
+    new_cfg=$(printf '%s\n' "$old_cfg" | ${pkgs.jq}/bin/jq ${escapeShellArg ". * ${builtins.toJSON cfg.settings} * {
         "devices": (${builtins.toJSON devices}${optionalString (cfg.devices == {} || ! cfg.overrideDevices) " + .devices"}),
         "folders": (${builtins.toJSON folders}${optionalString (cfg.folders == {} || ! cfg.overrideFolders) " + .folders"})
-    }')
-
-    echo "$new_cfg" | ${pkgs.jq}/bin/jq .
+    }"})
```

I also added some curl flags and removed formatting of `$new_cfg` in a second step.
