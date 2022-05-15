From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sun, 15 May 2022 16:27:57 +0000
Message-ID: <105910.rc873193090@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r873193090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -503,11 +516,85 @@ if [ "$action" = dry-build ]; then
> [...]
> +        kernel_version="$(ls "$kernel_dir/lib/modules" || echo Unknown)"
> +
> +        configurationRevision="$("$generation_dir/sw/bin/nixos-version" --configurationRevision 2> /dev/null || :)"
> +
> +        # Old nixos-version output ignored unknown flags and just printed the version
> +        # therefore the following workaround is done not to show the default output
> +        nixos_version_default="$("$generation_dir/sw/bin/nixos-version")"
> +        if [ "$configurationRevision" = "$nixos_version_default" ]; then

```suggestion
        if [ "$configurationRevision" == "$nixos_version_default" ]; then
```
