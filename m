From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Sun, 10 Jan 2021 17:08:20 +0000
Message-ID: <108947.rc554595485@nixpkgs.nixlore.dev>
In-Reply-To: <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r554595485
X-GitHub-Login: bouk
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

Same as in [nix-darwin](https://github.com/LnL7/nix-darwin/pull/270/files#r554594991), we need to keep these sourcings but should translate all those init files with babelfish
