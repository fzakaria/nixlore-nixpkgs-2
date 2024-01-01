From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nixos-rebuild` when cross building flakes
Date: Mon, 01 Jan 2024 18:21:59 +0000
Message-ID: <166502.rc1439068296@nixpkgs.nixlore.dev>
In-Reply-To: <166502.patch.8f7debeafaff@nixpkgs.nixlore.dev>
References: <166502@nixpkgs.nixlore.dev> <166502.patch.8f7debeafaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166502#discussion_r1439068296
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -397,9 +397,12 @@ if [[ -z $_NIXOS_REBUILD_REEXEC && -n $canRun && -z $fast ]]; then
>              SHOULD_REEXEC=1
>          fi
>      else
> -        runCmd nix "${flakeFlags[@]}" build --out-link "${tmpDir}/nixos-rebuild" "$flake#$flakeAttr.config.system.build.nixos-rebuild" "${extraBuildFlags[@]}" "${lockFlags[@]}"
> -        if p=$(readlink -e "${tmpDir}/nixos-rebuild"); then
> -            SHOULD_REEXEC=1
> +        targetSystem=$(runCmd nix eval --raw "$flake#$flakeAttr.pkgs.system")
> +        if [[ $(nix show-config --json | jq -r '.system.value') == $targetSystem ]]; then

It seems that all other `nix` invocations are made via `runCmd`, so we should do it here too.
```suggestion
        if [[ $(runCmd nix show-config --json | jq -r '.system.value') == $targetSystem ]]; then
```
