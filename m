From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Wed, 24 Feb 2021 13:32:07 +0000
Message-ID: <105910.rc581960280@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r581960280
X-GitHub-Login: xaverdh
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

This (`$kernel_dir/lib/modules`) might not exist in the unlikely case where the kernel is compiled without modules, so it probably should at least have `|| :` so that it doesn't exit.
