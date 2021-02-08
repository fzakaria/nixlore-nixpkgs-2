From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: mark enableGlusterFS as broken
Date: Mon, 08 Feb 2021 02:53:48 +0000
Message-ID: <112358.rc571753563@nixpkgs.nixlore.dev>
In-Reply-To: <112358.patch.1dc07455170c@nixpkgs.nixlore.dev>
References: <112358@nixpkgs.nixlore.dev> <112358.patch.1dc07455170c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112358#discussion_r571753563
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -158,7 +158,7 @@ stdenv.mkDerivation rec {
>      description = "The standard Windows interoperability suite of programs for Linux and Unix";
>      license = licenses.gpl3;
>      platforms = platforms.unix;
> -    broken = stdenv.isDarwin;
> +    broken = stdenv.isDarwin || enableGlusterFS;

Maybe add a comment *why* this is broken when used in conjunction with `enableGlusterFS`? (e.g. service fails to start, etc.)

Also I'd reword the commit to be `samba4: mark broken when used with enableGlusterFS option` or something.
