From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Tue, 12 Jan 2021 11:27:47 +0000
Message-ID: <108947.rc555701821@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc555288464@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc555288464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r555701821
X-GitHub-Login: kevingriffin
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

I agree. It's a little tricky because the guard below splicing the setup and teardown makes the function above not applicable, but I'll try to do it as cleanly as possible to avoid the dependency.
