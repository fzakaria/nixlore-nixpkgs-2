From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Thu, 06 Oct 2022 14:06:48 +0000
Message-ID: <194238.rc989096082@nixpkgs.nixlore.dev>
In-Reply-To: <194238.patch.77b091095252@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.patch.77b091095252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r989096082
X-GitHub-Login: winterqt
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

Setting `ldflags = [ "-s" "-w" "-X main.version=${version}" ]` is the cleaner thing to do here (and is what the [official build does](https://github.com/binwiederhier/ntfy/blob/46fcbdb8277a93224f4b1cc9e58c1f536cda02da/.goreleaser.yml#L12-13)).

(The first two flags strip the binary, which we'll eventually [do by default](https://github.com/NixOS/nixpkgs/issues/177698), but until then, let's set them here.)
