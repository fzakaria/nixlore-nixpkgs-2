From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix --install-bootloader
Date: Mon, 08 Nov 2021 16:02:21 +0000
Message-ID: <144429.rc744868593@nixpkgs.nixlore.dev>
In-Reply-To: <144429.rc744825758@nixpkgs.nixlore.dev>
References: <144429@nixpkgs.nixlore.dev> <144429.rc744825758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144429#discussion_r744868593
X-GitHub-Login: SuperSandro2000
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

There is no advantage of being posix compatible except that we easier create bugs and can't use convenience features of bash. Nixpkgs stdenv and commands can alway run in bash thanks to how nix works and heavily rely on that. Making everything posix compatible will be hard, it is most likely easier to boostrap bash on a new platform and IMO not a very good use of time.
