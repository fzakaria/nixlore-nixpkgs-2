From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Tue, 04 Oct 2022 23:42:50 +0000
Message-ID: <194238.rc987415449@nixpkgs.nixlore.dev>
In-Reply-To: <194238.rc987227377@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.rc987227377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r987415449
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -15,8 +21,19 @@ buildGoModule rec {
> [...]
> +    python3
> +    python3Packages.mkdocs-material
> +    python3Packages.mkdocs-minify
> +  ];
> +
>    preBuild = ''
> -    make cli-deps-static-sites
> +    sed -i 's# /bin/echo# echo#' Makefile

I don't really have a preference.

An even better solution would be to remove this upstream -- there's no benefit to hardcoding `/bin/echo` over using it from PATH in that context. Feel free to PR yourself, or if you don't want to, I'm happy to :)
