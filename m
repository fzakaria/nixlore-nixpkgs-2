From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Wed, 25 May 2022 10:07:55 +0000
Message-ID: <168413.rc881473254@nixpkgs.nixlore.dev>
In-Reply-To: <168413.r984558351@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev> <168413.r984558351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#discussion_r881473254
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libidn2/default.nix b/pkgs/development/libraries/libidn2/default.nix
> @@ -20,9 +22,19 @@ stdenv.mkDerivation rec {
> [...]
> +  # works around the fact that autoreconf'ing libidn2 causes it to insist on gtk-doc being present
> +  GTKDOCIZE = "echo";
> +
>    # The above patch causes the documentation to be regenerated, so the
>    # documentation tools are required.
> -  nativeBuildInputs = optionals stdenv.isDarwin [ help2man texinfo ];
> +  nativeBuildInputs = [
> +    # libidn2's Makefile forces an autoreconf if it notices changes to the ./configure script

Where exactly is that and how does autoreconfHook solve this? I'm a bit confused by this and I wasn't able to find what you are referring to in the libidn2 tarball.
