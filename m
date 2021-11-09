From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix --install-bootloader
Date: Tue, 09 Nov 2021 09:42:34 +0000
Message-ID: <144429.rc745444305@nixpkgs.nixlore.dev>
In-Reply-To: <144429.rc744825758@nixpkgs.nixlore.dev>
References: <144429@nixpkgs.nixlore.dev> <144429.rc744825758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144429#discussion_r745444305
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -126,8 +130,8 @@ while [ "$#" -gt 0 ]; do
>      esac
>  done
>  
> -if [ -n "$SUDO_USER" ]; then
> -    maybeSudo=(sudo --)
> +if [[ -n "$SUDO_USER" || -n $remoteSudo ]]; then

I had a look at that angle in the rest of the file. It's already a mix and has been for a few ~2 years so I landed on the sort of reasoning pointed out above.
