From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sun, 15 May 2022 16:26:48 +0000
Message-ID: <105910.rc873192945@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r873192945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -503,11 +516,85 @@ if [ "$action" = dry-build ]; then
> [...]
> +    }
> +    describe_generation(){
> +        generation_dir="$1"
> +        generation_number="$(generation_from_dir "$generation_dir")"
> +        nixos_version="$(cat "$generation_dir/nixos-version" 2> /dev/null || echo "Unknown")"
> +
> +        kernel_dir="$(dirname "$(realpath "$generation_dir/kernel")")"
> +        kernel_version="$(ls "$kernel_dir/lib/modules" || echo Unknown)"

```suggestion
        kernel_version="$(ls "$kernel_dir/lib/modules" || echo "Unknown")"
```
