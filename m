From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Thu, 26 May 2022 01:06:47 +0000
Message-ID: <168413.rc882232346@nixpkgs.nixlore.dev>
In-Reply-To: <168413.rc881473254@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev> <168413.rc881473254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#discussion_r882232346
X-GitHub-Login: ghost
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

It *is* the file mtimes.

This has led me to discover an even cleaner way to do this, which will be robust in the face of any other packages which do what `libidn2` does (although as I mentioned I have not found any).

Since I will be adding another commit to this PR, I'm going to "resolve" this conversation and continue below at the bottom of the discussion-chain so the other reviewers see the changes.

Thank you for prompting me to dig further into this!
