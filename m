From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: build offline documentation
Date: Thu, 04 May 2023 07:56:17 +0000
Message-ID: <229591.rc1184668946@nixpkgs.nixlore.dev>
In-Reply-To: <229591.patch.816aa8db8158@nixpkgs.nixlore.dev>
References: <229591@nixpkgs.nixlore.dev> <229591.patch.816aa8db8158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229591#discussion_r1184668946
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/just/default.nix b/pkgs/development/tools/just/default.nix
> @@ -42,13 +44,24 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  postBuild = ''
> +    cargo run --package generate-book
> +
> +    # No linkcheck in sandbox
> +    echo 'optional = true' >> book/en/book.toml
> +    mdbook build book/en
> +    find .

this `find` can go next update i guess
