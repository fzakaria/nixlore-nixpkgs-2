From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 12:30:27 +0000
Message-ID: <146515.rc754227436@nixpkgs.nixlore.dev>
In-Reply-To: <146515.rc752833126@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.rc752833126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754227436
X-GitHub-Login: balsoft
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

That would require an update to be simultaneous in both Nix and nixpkgs, which is a lot more difficult to orchestrate correctly.
