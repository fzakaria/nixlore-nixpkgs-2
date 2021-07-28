From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] support installation of luarocks packages as vim plugins
Date: Wed, 28 Jul 2021 12:46:17 +0000
Message-ID: <131499.rc678266294@nixpkgs.nixlore.dev>
In-Reply-To: <131499@nixpkgs.nixlore.dev>
References: <131499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131499#discussion_r678266294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
> @@ -89,6 +89,10 @@ function convert_pkg() {
>          echo "Skipping comment ${*}" >&2
>          return
>      fi
> +
> +	# Normalize package name
> +	nix_pkg_name_normalized=$(sed 's/\./-/' <(echo "$nix_pkg_name"))

```suggestion
    # Normalize package name
    nix_pkg_name_normalized=$(sed 's/\./-/' <(echo "$nix_pkg_name"))
```
