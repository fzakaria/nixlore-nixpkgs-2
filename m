From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Tue, 04 Oct 2022 18:47:06 +0000
Message-ID: <194238.rc987222867@nixpkgs.nixlore.dev>
In-Reply-To: <194238.rc986296143@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.rc986296143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r987222867
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -15,8 +21,19 @@ buildGoModule rec {
> [...]
> +    python3Packages.mkdocs-minify
> +  ];
> +
>    preBuild = ''
> -    make cli-deps-static-sites
> +    sed -i 's# /bin/echo# echo#' Makefile
> +    ln -s ${nodeDependencies}/lib/node_modules web/node_modules
> +    DISABLE_ESLINT_PLUGIN=true make web-build docs-build

Ah, got it, thanks! Sorry, I didn't actually test my change, and only grepped around with the GitHub search (which isn't the best, no clue why I didn't use CS).
