From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sat, 22 Aug 2020 07:03:34 +0000
Message-ID: <95569.rc475056694@nixpkgs.nixlore.dev>
In-Reply-To: <95569.patch.da5f53542645@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev> <95569.patch.da5f53542645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#discussion_r475056694
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -14,7 +16,13 @@ stdenv.mkDerivation rec {
> [...]
> -  NIX_LDFLAGS = "-lcrypto -lpcre -lreadline -lgc -lsqlite3";
> +  NIX_LDFLAGS = toString(lib.optionals (!minimal) [
> +    "-lcrypto"
> +    "-lgc"
> +    "-lpcre"
> +    "-lreadline"
> +    "-lsqlite3"
> +  ]);

This doesn't look right to me, if these libraries aren't linked into the compiler explicitly the compiler will still potentially load the libraries at runtime with `dlopen`. Is it possible to leave them in or does that create a dependency loop? Ref #95692
