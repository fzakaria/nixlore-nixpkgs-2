From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Thu, 06 Oct 2022 15:00:01 +0000
Message-ID: <194238.rc989161959@nixpkgs.nixlore.dev>
In-Reply-To: <194238.rc989096082@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.rc989096082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r989161959
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -15,8 +21,23 @@ buildGoModule rec {
> [...]
> +    python3
> +    python3Packages.mkdocs-material
> +    python3Packages.mkdocs-minify
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's# /bin/echo# echo#' Makefile
> +    sed -i 's/version = "dev"/version = "${version}"/' main.go

Oh nice! I searched online but couldn't find a way to override that.
