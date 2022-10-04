From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Tue, 04 Oct 2022 07:20:22 +0000
Message-ID: <194238.rc986514080@nixpkgs.nixlore.dev>
In-Reply-To: <194238.rc986296143@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.rc986296143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r986514080
X-GitHub-Login: arjan-s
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

They actually are embedded in the binary. [See here](https://github.com/binwiederhier/ntfy/blob/main/server/server.go#L86) and [here](https://github.com/binwiederhier/ntfy/blob/main/server/server.go#L402).
If we don't embed the docs, we'd have to patch something, because the build script errors while building:
```
Building subPackage .
server/server.go:86:13: pattern docs: no matching files found
error: builder for '/nix/store/mn2sq5f3b00j7qg9fd806vnal4rcwkgz-ntfy-sh-1.28.0.drv' failed with exit code 1;
```
