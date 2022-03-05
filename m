From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Reexec when using flakes
Date: Sat, 05 Mar 2022 10:03:36 +0000
Message-ID: <153981.rc820077514@nixpkgs.nixlore.dev>
In-Reply-To: <153981.rc820066858@nixpkgs.nixlore.dev>
References: <153981@nixpkgs.nixlore.dev> <153981.rc820066858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153981#discussion_r820077514
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -343,6 +333,25 @@ if [[ -n $flake ]]; then
> [...]
> +# Re-execute nixos-rebuild from the Nixpkgs tree.
> +if [[ -z $_NIXOS_REBUILD_REEXEC && -n $canRun && -z $fast ]]; then
> +    if [[ -z $flake ]]; then
> +        if p=$(nix-build --no-out-link --expr 'with import <nixpkgs/nixos> {}; config.system.build.nixos-rebuild' "${extraBuildFlags[@]}"); then
> +            SHOULD_REEXEC=1
> +        fi
> +    else
> +        if p=$(nix "${flakeFlags[@]}" build --no-link --json "$flake#$flakeAttr.config.system.build.nixos-rebuild" "${extraBuildFlags[@]}" "${lockFlags[@]}" | jq -r ".[0].outputs.out"); then

`jq` can be re-added to the derivation here: https://github.com/NixOS/nixpkgs/commit/c75bc3abc760a07eb7afc0be26eb1813a9867a84
