From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Tue, 04 Oct 2022 18:52:25 +0000
Message-ID: <194238.rc987227377@nixpkgs.nixlore.dev>
In-Reply-To: <194238.patch.77b091095252@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.patch.77b091095252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r987227377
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

Is there a reason this is a space, then `/bin/echo`? It looks like removing that would work fine, given [the context](https://github.com/binwiederhier/ntfy/blob/e0ad926ce9753a0ee5186a90a749d2333a9468ef/Makefile#L100).

(If it's better this way for whatever reason, keep it by all means -- I'm just curious :)
