From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Fri, 19 Nov 2021 03:13:21 +0000
Message-ID: <146515.rc752833126@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r752833126
X-GitHub-Login: Artturin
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

logic like this could be useful for setting the nix-profile so users could just use that env var in their scripts instead of having to accommodate 3 possible separate locations

`NIX_USER_PROFILE_PATH` perhaps?

on second thought that'll be nixos only but we'll want that on non nixos distros too so can nix somehow do it?
