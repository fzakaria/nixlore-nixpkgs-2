From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Mon, 03 Oct 2022 15:45:41 +0000
Message-ID: <194238.rc985955139@nixpkgs.nixlore.dev>
In-Reply-To: <194238.patch.77b091095252@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.patch.77b091095252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r985955139
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -15,8 +21,21 @@ buildGoModule rec {
> [...]
> +
>    preBuild = ''
> -    make cli-deps-static-sites
> +    sed -i 's# /bin/echo# echo#' Makefile
> +    sed -i 's#react-scripts build#DISABLE_ESLINT_PLUGIN=true react-scripts build#' web/package.json
> +    ln -s ${nodeDependencies}/lib/node_modules web/node_modules
> +    make web-build
> +    make docs-build

I think these can be collapsed?

```suggestion
    make web-build docs-build
```
