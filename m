From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: disable PMA on musl
Date: Wed, 11 Jan 2023 00:42:10 +0000
Message-ID: <210124.rc1066474190@nixpkgs.nixlore.dev>
In-Reply-To: <210124.patch.891713cf766d@nixpkgs.nixlore.dev>
References: <210124@nixpkgs.nixlore.dev> <210124.patch.891713cf766d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210124#discussion_r1066474190
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
> @@ -46,6 +46,12 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      (if withSigsegv then "--with-libsigsegv-prefix=${libsigsegv}" else "--without-libsigsegv")
>      (if interactive then "--with-readline=${readline.dev}" else "--without-readline")
> +  ]
> +  # nixpkgs on musl targets defaults to CFLAGS=-fPIE. That is incompatible with
> +  # LDFLAGS=-no-pie that --enable-pma requests. Until gawk is fixed let's disable
> +  # pma on affected targets.

I don't think gawk can be "fixed", as PIE sounds like it would totally break gawk's ability to dump state out and load it back in.

Couldn't we just disable pie?
