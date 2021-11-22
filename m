From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 12:13:04 +0000
Message-ID: <146515.rc754213308@nixpkgs.nixlore.dev>
In-Reply-To: <146515.rc752833126@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.rc752833126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754213308
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -620,8 +620,17 @@ in
> [...]
> +        NIX_DEFEXPR="$HOME/.nix-defexpr"
> +        if ! [ -e "$NIX_DEFEXPR" ]; then
> +            if [ -n "$XDG_DATA_HOME" ]; then
> +                NIX_DEFEXPR="$XDG_DATA_HOME/nix/defexpr"
> +            else
> +                NIX_DEFEXPR="$HOME/.local/share/nix/defexpr"
> +            fi
> +        fi

Nix has a setup script that has to be sourced in order to bring nix into the PATH, with the proper ssl certs for packages to use. So that would be a good place to define the variable.
