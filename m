From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Mon, 11 Jan 2021 19:28:34 +0000
Message-ID: <108947.rc555286608@nixpkgs.nixlore.dev>
In-Reply-To: <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r555286608
X-GitHub-Login: cole-h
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

Useless parens.

```suggestion
          ${if cfg.translateEnvironment
          then "source /etc/fish/set-environment.fish"
          else "fenv source ${config.system.build.setEnvironment}"}
```
