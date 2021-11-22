From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:17:07 +0000
Message-ID: <146515.rc754675971@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754675971
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -620,8 +620,17 @@ in
> [...]
> -        if [ -e "$HOME/.nix-defexpr/channels" ]; then
> -          export NIX_PATH="$HOME/.nix-defexpr/channels''${NIX_PATH:+:$NIX_PATH}"
> +        NIX_DEFEXPR="$HOME/.nix-defexpr"
> +        if ! [ -e "$NIX_DEFEXPR" ]; then
> +            if [ -n "$XDG_DATA_HOME" ]; then
> +                NIX_DEFEXPR="$XDG_DATA_HOME/nix/defexpr"
> +            else
> +                NIX_DEFEXPR="$HOME/.local/share/nix/defexpr"

```suggestion
        NIX_DEFEXPR="$HOME/.nix-defexpr"
        if ! [ -e "$NIX_DEFEXPR" ]; then
            if [ -n "$XDG_STATE_HOME" ]; then
                NIX_DEFEXPR="$XDG_STATE_HOME/nix/defexpr"
            else
                NIX_DEFEXPR="$HOME/.local/state/nix/defexpr"
```
