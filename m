From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Reexec when using flakes
Date: Sat, 05 Mar 2022 17:49:30 +0000
Message-ID: <153981.rc820131121@nixpkgs.nixlore.dev>
In-Reply-To: <153981.rc820066858@nixpkgs.nixlore.dev>
References: <153981@nixpkgs.nixlore.dev> <153981.rc820066858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153981#discussion_r820131121
X-GitHub-Login: wentasah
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

Yes, I understood that. If others think that adding `jq` back and using it instead of `readlink` is the right thing to do, I'll accept it :-). In most situations, it will make no difference. In the end, `jq` is pretty lightweight (dependency-wise). My point was that if there are two possible solutions, one that needs a dependency and another that does not, I prefer the latter.
