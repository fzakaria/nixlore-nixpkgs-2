From: "ReneHollander" <ReneHollander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: disable unlock timeout with systemd
Date: Sat, 13 May 2023 11:14:27 +0000
Message-ID: <229318.rc1192966651@nixpkgs.nixlore.dev>
In-Reply-To: <229318.rc1186729754@nixpkgs.nixlore.dev>
References: <229318@nixpkgs.nixlore.dev> <229318.rc1186729754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229318#discussion_r1192966651
X-GitHub-Login: ReneHollander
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

Done. I still left the timeout to be infinite since I don't know why somebody want to have this time out by default.

> (and for that matter, so should the import timeout).

Which import timeout? You mean all the hardcoded retry amounts?
