From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Tue, 30 Nov 2021 00:23:25 +0000
Message-ID: <147272.rc758836652@nixpkgs.nixlore.dev>
In-Reply-To: <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev> <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#discussion_r758836652
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -463,15 +485,15 @@ fi
> [...]
>          if [[ -z $flake ]]; then
>              pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system "${extraBuildFlags[@]}")"
>          else
>              pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
>          fi
>          copyToTarget "$pathToConfig"
> -        targetHostCmd nix-env -p "$profile" --set "$pathToConfig"
> +        targetHostCmd nix-env -p "$profile" --set "$pathToConfig" 2>&1 | msgPipe

Do we not want to keep stdout and stderr separate for logging purposes? I think the journal treats them differently.
