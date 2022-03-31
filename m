From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nixos-rebuild` when cross building flakes
Date: Thu, 31 Mar 2022 15:41:05 +0000
Message-ID: <166502.rc839759235@nixpkgs.nixlore.dev>
In-Reply-To: <166502.patch.8f7debeafaff@nixpkgs.nixlore.dev>
References: <166502@nixpkgs.nixlore.dev> <166502.patch.8f7debeafaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166502#discussion_r839759235
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -389,9 +389,12 @@ if [[ -z $_NIXOS_REBUILD_REEXEC && -n $canRun && -z $fast ]]; then
> [...]
>      else
> -        runCmd nix "${flakeFlags[@]}" build --out-link "${tmpDir}/nixos-rebuild" "$flake#$flakeAttr.config.system.build.nixos-rebuild" "${extraBuildFlags[@]}" "${lockFlags[@]}"
> -        if p=$(readlink -e "${tmpDir}/nixos-rebuild"); then
> -            SHOULD_REEXEC=1
> +        if runCmd nix "${flakeFlags[@]}" build --out-link "${tmpDir}/nixos-rebuild" "$flake#$flakeAttr.config.system.build.nixos-rebuild" "${extraBuildFlags[@]}" "${lockFlags[@]}"; then
> +            if p=$(readlink -e "${tmpDir}/nixos-rebuild"); then
> +                SHOULD_REEXEC=1
> +            fi

```suggestion
        if runCmd nix "${flakeFlags[@]}" build --out-link "${tmpDir}/nixos-rebuild" "$flake#$flakeAttr.config.system.build.nixos-rebuild" "${extraBuildFlags[@]}" "${lockFlags[@]}" &&
                p=$(readlink -e "${tmpDir}/nixos-rebuild"); then
            SHOULD_REEXEC=1
```
