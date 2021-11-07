From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix --install-bootloader
Date: Sun, 07 Nov 2021 12:52:41 +0000
Message-ID: <144429.rc744253914@nixpkgs.nixlore.dev>
In-Reply-To: <144429.rc744113716@nixpkgs.nixlore.dev>
References: <144429@nixpkgs.nixlore.dev> <144429.rc744113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144429#discussion_r744253914
X-GitHub-Login: Artturin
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

The env var should always be preserved so users can do it without the flag as seen here https://nixos.wiki/wiki/Bootloader#Re-installing_the_bootloader
