From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nixos-rebuild` when cross building flakes
Date: Tue, 17 Dec 2024 22:58:48 +0000
Message-ID: <166502.rc1889347671@nixpkgs.nixlore.dev>
In-Reply-To: <166502.patch.8f7debeafaff@nixpkgs.nixlore.dev>
References: <166502@nixpkgs.nixlore.dev> <166502.patch.8f7debeafaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166502#discussion_r1889347671
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -407,9 +407,12 @@ if [[ -z $_NIXOS_REBUILD_REEXEC && -n $canRun && -z $fast ]]; then
> [...]
> -        if p=$(readlink -e "${tmpDir}/nixos-rebuild"); then
> -            SHOULD_REEXEC=1
> +        targetSystem=$(runCmd nix eval --raw "$flake#$flakeAttr.pkgs.system")
> +        if [[ $(runCmd nix show-config --json | jq -r '.system.value') == $targetSystem ]]; then
> +            runCmd nix "${flakeFlags[@]}" build --out-link "${tmpDir}/nixos-rebuild" "$flake#$flakeAttr.config.system.build.nixos-rebuild" "${extraBuildFlags[@]}" "${lockFlags[@]}"
> +            if p=$(readlink -e "${tmpDir}/nixos-rebuild"); then
> +                SHOULD_REEXEC=1
> +            fi

I think the solution should work for both Flakes and non-Flakes systems. Now that `nixos-rebuild` has `--file` and `--attr`, I think it is possible that a non-Flakes system also hits the same issue.
