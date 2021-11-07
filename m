From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix --install-bootloader
Date: Sun, 07 Nov 2021 13:17:45 +0000
Message-ID: <144429.rc744257231@nixpkgs.nixlore.dev>
In-Reply-To: <144429.rc744113716@nixpkgs.nixlore.dev>
References: <144429@nixpkgs.nixlore.dev> <144429.rc744113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144429#discussion_r744257231
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -100,7 +100,7 @@ while [ "$#" -gt 0 ]; do
>          shift 1
>          ;;
>        --use-remote-sudo)
> -        maybeSudo=(sudo --)
> +        maybeSudo=(sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER --)

I missed the variable already being documented as an API.
