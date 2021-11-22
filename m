From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:12:30 +0000
Message-ID: <146515.rc754673503@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754673503
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-channel-branches.sh b/maintainers/scripts/update-channel-branches.sh
> @@ -66,8 +66,17 @@ if currentSystem=$(nixos-version 2>/dev/null); then
> [...]
> -echo "Fetching channels from $HOME/.nix-defexpr:"
> -for revFile in : $(find -L "$HOME/.nix-defexpr/" -maxdepth 4 -name svn-revision); do
> +NIX_DEFEXPR="$HOME/.nix-defexpr"
> +if ! [ -e "$NIX_DEFEXPR" ]; then
> +    if [ -n "$XDG_DATA_HOME" ]; then
> +        NIX_DEFEXPR="$XDG_DATA_HOME/nix/defexpr"
> +    else
> +        NIX_DEFEXPR="$HOME/.local/share/nix/defexpr"

```suggestion
    if [ -n "$XDG_STATE_HOME" ]; then
        NIX_DEFEXPR="$XDG_STATE_HOME/nix/defexpr"
    else
        NIX_DEFEXPR="$HOME/.local/state/nix/defexpr"
```
