From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Reexec when using flakes
Date: Sat, 05 Mar 2022 08:22:08 +0000
Message-ID: <153981.rc820066858@nixpkgs.nixlore.dev>
In-Reply-To: <153981.patch.c1bc8de9e3f1@nixpkgs.nixlore.dev>
References: <153981@nixpkgs.nixlore.dev> <153981.patch.c1bc8de9e3f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153981#discussion_r820066858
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

`jq` might not be available, don't use it. I'd call nix with `--out-link "${tmpDir}/result"` and then read the path with `readlink -f "${tmpDir}/result"`, as is done later in the script in `nixFlakeBuild`.
