From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Thu, 25 Feb 2021 07:09:04 +0000
Message-ID: <105910.rc582591072@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc581960280@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc581960280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r582591072
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -422,11 +434,76 @@ if [ "$action" = dry-build ]; then
> [...]
> +    }
> +    describe_generation(){
> +        generation_dir="$1"
> +        generation_number="$(generation_from_dir "$generation_dir")"
> +        nixos_version="$(cat "$generation_dir/nixos-version" 2> /dev/null || echo "Unknown")"
> +
> +        kernel_dir="$(dirname "$(realpath "$generation_dir/kernel")")"
> +        kernel_version="$(ls "$kernel_dir/lib/modules")"

Now you got me thinking: the install-grub skript [seems to assume](https://github.com/NixOS/nixpkgs/blob/6e2f594665a0ddd36b1cb764cb42474a0a8f08e5/nixos/modules/system/boot/loader/grub/install-grub.pl#L543-L546) `lib/modules` exists if `nixos-version` isn't there. Is that a valid assumption?
