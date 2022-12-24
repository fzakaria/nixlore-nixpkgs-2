From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: remove nixbld users if auto-allocating UIDs
Date: Sat, 24 Dec 2022 16:33:52 +0000
Message-ID: <205933.rc1056849124@nixpkgs.nixlore.dev>
In-Reply-To: <205933.rc1056848217@nixpkgs.nixlore.dev>
References: <205933@nixpkgs.nixlore.dev> <205933.rc1056848217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205933#discussion_r1056849124
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -792,7 +792,10 @@ in
>          fi
>        '';
>  
> -    nix.nrBuildUsers = mkDefault (max 32 (if cfg.settings.max-jobs == "auto" then 0 else cfg.settings.max-jobs));
> +    nix.nrBuildUsers = mkDefault (
> +      if cfg.settings.auto-allocate-uids or false then 0

Well, the fact that we're able to reference arbitrary settings in the configuration is one of the main [motivations](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1) of doing things this way. Do you have a specific concern in mind?

The `or false` does feel a bit ugly, that could be fixed by making `auto-allocate-uids` an explicit option, but this is an experimental feature so maybe we don't want that.
