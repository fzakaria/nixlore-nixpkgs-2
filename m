From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: disable PMA on musl
Date: Wed, 11 Jan 2023 07:22:57 +0000
Message-ID: <210124.rc1066648218@nixpkgs.nixlore.dev>
In-Reply-To: <210124.rc1066474190@nixpkgs.nixlore.dev>
References: <210124@nixpkgs.nixlore.dev> <210124.rc1066474190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210124#discussion_r1066648218
X-GitHub-Login: trofi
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

Yeah, I wanted to say "fixed" in terms or fully disabling PIE. I sent this thing upstream yesterday (but mailing lists took a while to catch up): https://lists.gnu.org/archive/html/bug-gawk/2023-01/msg00014.html
