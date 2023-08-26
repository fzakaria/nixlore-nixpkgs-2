From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add list-generations
Date: Sat, 26 Aug 2023 23:01:37 +0000
Message-ID: <250501.rc1306574628@nixpkgs.nixlore.dev>
In-Reply-To: <250501.patch.cc625486c488@nixpkgs.nixlore.dev>
References: <250501@nixpkgs.nixlore.dev> <250501.patch.cc625486c488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250501#discussion_r1306574628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -507,6 +511,87 @@ if [ "$action" = dry-build ]; then
> [...]
> +        fi
> +
> +        # jq automatically quotes the output => don't try to quote it in output!
> +        build_date="$(stat "$generation_dir" --format=%W | jq 'todate')"
> +
> +        pushd "$generation_dir/specialisation/" > /dev/null || :;
> +        specialisation_list=(*)
> +        popd > /dev/null || :;

```suggestion
        pushd "$generation_dir/specialisation/" > /dev/null || :
        specialisation_list=(*)
        popd > /dev/null || :
```
