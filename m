From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Enable '--with-termlib' & '--with-versioned-symbols'
Date: Tue, 15 Jun 2021 20:47:11 +0000
Message-ID: <126991.rc652138931@nixpkgs.nixlore.dev>
In-Reply-To: <126991.patch.4177b2d3e9a0@nixpkgs.nixlore.dev>
References: <126991@nixpkgs.nixlore.dev> <126991.patch.4177b2d3e9a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126991#discussion_r652138931
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -68,6 +77,7 @@ stdenv.mkDerivation rec {
>        "--bindir=$dev/bin"
>        "--mandir=$man/share/man"
>        "--with-pkg-config-libdir=$PKG_CONFIG_LIBDIR"
> +      ${lib.optionalString symversion "--with-versioned-symbols=$PWD/package/ncursestw.map"}

Honestly I'm not 100% sure what the right approach here is.

I was hoping this would address some issues I had been running into around "no version information available" noise but it doesn't seem to be the case (at least based on a quick local test).
