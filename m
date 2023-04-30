From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Sun, 30 Apr 2023 13:35:03 +0000
Message-ID: <226088.rc1181232925@nixpkgs.nixlore.dev>
In-Reply-To: <226088.rc1181231650@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev> <226088.rc1181231650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#discussion_r1181232925
X-GitHub-Login: lassulus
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

Should we shellescape folders and devices also?
