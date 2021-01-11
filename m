From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Mon, 11 Jan 2021 19:32:00 +0000
Message-ID: <108947.rc555288464@nixpkgs.nixlore.dev>
In-Reply-To: <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r555288464
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -105,72 +129,165 @@ in
> [...]
> +        etc."fish/interactiveShellInit".text = cfge.interactiveShellInit;
> +      })
> +
> +      {
> +        etc."fish/nixos-env-preinit.fish".text = ''
> +        # This happens before $__fish_datadir/config.fish sets fish_function_path, so it is currently
> +        # unset. We set it and then completely erase it, leaving its configuration to $__fish_datadir/config.fish
> +        set fish_function_path ${pkgs.fishPlugins.foreign-env}/share/fish/vendor_functions.d $__fish_datadir/functions

Seems weird to rely on both foreign-env and babelfish if babelfish is enabled. This should probably be gated on babelfish not being used.
