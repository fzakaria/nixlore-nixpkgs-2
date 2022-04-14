From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Thu, 14 Apr 2022 06:13:34 +0000
Message-ID: <168413.rc850114316@nixpkgs.nixlore.dev>
In-Reply-To: <168413.rc850093946@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev> <168413.rc850093946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#discussion_r850114316
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libidn2/default.nix b/pkgs/development/libraries/libidn2/default.nix
> @@ -20,9 +22,19 @@ stdenv.mkDerivation rec {
> [...]
>    # The above patch causes the documentation to be regenerated, so the
>    # documentation tools are required.
> -  nativeBuildInputs = optionals stdenv.isDarwin [ help2man texinfo ];
> +  nativeBuildInputs = [
> +    # libidn2's Makefile forces an autoreconf if it notices changes to the ./configure script
> +    autoreconfHook buildPackages.pkg-config
> +  ] ++  optionals stdenv.isDarwin [
> +    help2man texinfo

Good question; I don't really know.  I don't have Darwin hardware to test so I wanted to err on the side of not breaking anything.  I don't really understand why those buildInputs were there in the first place.
