From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some nixos-rebuild lints
Date: Fri, 26 Nov 2021 02:43:28 +0000
Message-ID: <147449.rc757197005@nixpkgs.nixlore.dev>
In-Reply-To: <147449.patch.311bfc8b7107@nixpkgs.nixlore.dev>
References: <147449@nixpkgs.nixlore.dev> <147449.patch.311bfc8b7107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147449#discussion_r757197005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -464,15 +464,15 @@ fi
> [...]
>              pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system "${extraBuildFlags[@]}")"
>          else
>              pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
>          fi
>          copyToTarget "$pathToConfig"
>          targetHostCmd nix-env -p "$profile" --set "$pathToConfig"
> -    elif [ "$action" = test -o "$action" = build -o "$action" = dry-build -o "$action" = dry-activate ]; then
> +    elif [[ "$action" = test ]] || [[ "$action" = build ]] || [[ "$action" = dry-build ]] || [[ "$action" = dry-activate ]]; then

```suggestion
    elif [[ "$action" = test || "$action" = build || "$action" = dry-build || "$action" = dry-activate ]]; then
```
I think we should at least remove the optional ]] [[ in between. It makes the code shorter and for me personally way easier to understand. I would also be fine with keeping the -o to reduce the diff.
