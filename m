From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Tue, 30 Nov 2021 00:17:09 +0000
Message-ID: <147272.rc758834168@nixpkgs.nixlore.dev>
In-Reply-To: <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev> <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#discussion_r758834168
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -45,7 +67,7 @@ while [ "$#" -gt 0 ]; do
>          action="$i"
>          ;;
>        --install-grub)
> -        echo "$0: --install-grub deprecated, use --install-bootloader instead" >&2
> +        msg "$0: --install-grub deprecated, use --install-bootloader instead"

This changes the semantics, since the message is no longer sent to stderr. You could either keep the redirect here, or use `$1` in `msg` to indicate the target file descriptor, as in `printf '%s\n' "$@" >&"$1"`.
