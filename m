From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix --install-bootloader
Date: Sun, 07 Nov 2021 04:58:38 +0000
Message-ID: <144429.rc744202816@nixpkgs.nixlore.dev>
In-Reply-To: <144429.rc744113716@nixpkgs.nixlore.dev>
References: <144429@nixpkgs.nixlore.dev> <144429.rc744113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144429#discussion_r744202816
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

Done. As an aside passing state via envvars through nixos-rebuild -> switch-to-configuration -> systemd-boot-builder seems a bit error prone. Is there a better way to fix the way these three scripts are coordinating for this feature? With some direction I'd be happy to tackle a change like that as a separate PR.
