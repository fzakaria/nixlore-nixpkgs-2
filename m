From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Fri, 26 Nov 2021 23:39:37 +0000
Message-ID: <147272.rc757717751@nixpkgs.nixlore.dev>
In-Reply-To: <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev> <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#discussion_r757717751
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -519,16 +537,15 @@ fi
>  # If we're not just building, then make the new configuration the boot
>  # default and/or activate it now.
>  if [ "$action" = switch -o "$action" = boot -o "$action" = test -o "$action" = dry-activate ]; then
> -    if ! targetHostCmd "$pathToConfig/bin/switch-to-configuration" "$action"; then
> -        echo "warning: error(s) occurred while switching to the new configuration" >&2
> +    if ! $(targetHostCmd "$pathToConfig/bin/switch-to-configuration" "$action" 1>&3 2>&3); then

`2>&1 | msgPipe` did not work
