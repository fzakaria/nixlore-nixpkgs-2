From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Mon, 11 Jan 2021 00:51:03 +0000
Message-ID: <108947.rc554649657@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc554595485@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc554595485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r554649657
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -157,11 +138,6 @@ in
>        status --is-interactive; and not set -q __fish_nixos_interactive_config_sourced
>        and begin
>          ${fishAliases}
> -
> -        set --prepend fish_function_path ${pkgs.fishPlugins.foreign-env}/share/fish/vendor_functions.d
> -        fenv source /etc/fish/foreign-env/interactiveShellInit > /dev/null
> -        set -e fish_function_path[1]

Ah, I see, I was thinking `cfge` was the configuration for the module, but it's the environment configuration. I'll make the change to translate these with babelfish here and in nix-darwin.
