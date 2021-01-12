From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Tue, 12 Jan 2021 11:28:11 +0000
Message-ID: <108947.rc555702032@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc555286608@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc555286608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r555702032
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -105,72 +129,165 @@ in
> [...]
> +        # unset. We set it and then completely erase it, leaving its configuration to $__fish_datadir/config.fish
> +        set fish_function_path ${pkgs.fishPlugins.foreign-env}/share/fish/vendor_functions.d $__fish_datadir/functions
> +
> +        # source the NixOS environment config
> +        if [ -z "$__NIXOS_SET_ENVIRONMENT_DONE" ]
> +          ${(if cfg.translateEnvironment
> +          then "source /etc/fish/set-environment.fish"
> +          else "fenv source ${config.system.build.setEnvironment}")}

I'll incorporate this change.
