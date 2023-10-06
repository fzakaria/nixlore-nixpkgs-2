From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: match stale ids by subtracting in jq
Date: Fri, 06 Oct 2023 09:15:28 +0000
Message-ID: <259259.rc1348460218@nixpkgs.nixlore.dev>
In-Reply-To: <259259.patch.82b59a8fb233@nixpkgs.nixlore.dev>
References: <259259@nixpkgs.nixlore.dev> <259259.patch.82b59a8fb233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259259#discussion_r1348460218
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -51,79 +55,82 @@ let
> [...]
> -        (map (new_cfg: ''
> -          curl -d ${lib.escapeShellArg (builtins.toJSON new_cfg)} -X POST ${s.baseAddress}
> -        ''))
> +
> +    ${if (cfg.overrideDevices && cfg.overrideFolders) then ''
> +      # If we need to override both devices and folders, we can just use a single PUT request to push the new config
> +      curl -X PUT ${cfg.guiAddress}/rest/config -d ${lib.escapeShellArg (builtins.toJSON newConfig)}
> +    '' else

I don't like how the behavior of this script changes fundamentally when someone changes these `override{Folder,Device}s`...
