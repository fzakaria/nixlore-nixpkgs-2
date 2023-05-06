From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: disable unlock timeout with systemd
Date: Sat, 06 May 2023 18:17:48 +0000
Message-ID: <229318.rc1186729754@nixpkgs.nixlore.dev>
In-Reply-To: <229318.patch.dbb940f43314@nixpkgs.nixlore.dev>
References: <229318@nixpkgs.nixlore.dev> <229318.patch.dbb940f43314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229318#discussion_r1186729754
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -159,7 +167,7 @@ let
>                    tries=3
>                    success=false
>                    while [[ $success != true ]] && [[ $tries -gt 0 ]]; do
> -                    ${systemd}/bin/systemd-ask-password "Enter key for $ds:" | ${cfgZfs.package}/sbin/zfs load-key "$ds" \
> +                    ${systemd}/bin/systemd-ask-password --timeout=0 "Enter key for $ds:" | ${cfgZfs.package}/sbin/zfs load-key "$ds" \

This timeout should probably be configurable with an option like `boot.zfs.passwordTimeout` or something (and for that matter, so should the import timeout).
