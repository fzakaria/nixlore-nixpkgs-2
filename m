From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Thu, 06 Oct 2022 09:07:31 +0000
Message-ID: <194238.rc988763827@nixpkgs.nixlore.dev>
In-Reply-To: <194238.rc988260104@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.rc988260104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r988763827
X-GitHub-Login: arjan-s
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

Added. I don't have darwin myself, so I can't test locally. Let's see if ofborg thinks it's okay now.
