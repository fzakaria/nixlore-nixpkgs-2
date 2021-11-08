From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix --install-bootloader
Date: Mon, 08 Nov 2021 15:19:17 +0000
Message-ID: <144429.rc744825758@nixpkgs.nixlore.dev>
In-Reply-To: <144429.patch.bc5a610cb7a0@nixpkgs.nixlore.dev>
References: <144429@nixpkgs.nixlore.dev> <144429.patch.bc5a610cb7a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144429#discussion_r744825758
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

```suggestion
if [ -n "$SUDO_USER" ] || [ -n $remoteSudo ]; then
```
Just a suggestion to avoid it relying on bashisms, remaning sh/posix compatible =)
