From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Wed, 05 Oct 2022 19:14:54 +0000
Message-ID: <194238.rc988260104@nixpkgs.nixlore.dev>
In-Reply-To: <194238.patch.77b091095252@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.patch.77b091095252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r988260104
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -15,8 +21,22 @@ buildGoModule rec {
> [...]
> +  postPatch = ''
> +    sed -i 's# /bin/echo# echo#' Makefile
> +  '';
> +
>    preBuild = ''
> -    make cli-deps-static-sites
> +    ln -s ${nodeDependencies}/lib/node_modules web/node_modules
> +    DISABLE_ESLINT_PLUGIN=true make web-build docs-build

Can you set `npm_config_offline=true` here? This fixes the [failure on Darwin](https://logs.nix.ci/?key=nixos/nixpkgs.194238&attempt_id=476b5968-8c55-4dba-8d4f-64ddd0d94b5a).
