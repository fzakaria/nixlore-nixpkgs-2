From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix --install-bootloader
Date: Mon, 08 Nov 2021 16:04:58 +0000
Message-ID: <144429.rc744870973@nixpkgs.nixlore.dev>
In-Reply-To: <144429.rc744825758@nixpkgs.nixlore.dev>
References: <144429@nixpkgs.nixlore.dev> <144429.rc744825758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144429#discussion_r744870973
X-GitHub-Login: x10an14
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

That's fair enough, thank you for enlightening me! I thought NixOS's default of `sh` was [ash](https://linux.die.net/man/1/ash), not `bash` you see =)

Feel free to ignore my suggestion!
