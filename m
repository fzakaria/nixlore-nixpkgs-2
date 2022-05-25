From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Wed, 25 May 2022 23:10:48 +0000
Message-ID: <168413.rc882190110@nixpkgs.nixlore.dev>
In-Reply-To: <168413.rc881473254@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev> <168413.rc881473254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#discussion_r882190110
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

> how does autoreconfHook solve this?

Partial answer that I am sure of: it makes sure that `autoconf` is in the `$PATH` when the builder is run, so that when libidn2 attempts to autoreconf itself it doesn't fail due to inability to locate autoconf.

More-complete answer that I am *not* sure of: if we run autoreconf ourselves (via `autoreconfHook`), whatever part of libidn2's build process is looking to see "do we need to autoreconf?" decides "no" if we ran autoreconf.

I suspect that the "do we need to autoreconf" check is based on file modification times.

**I am investigating this to determine where this check is in libidn2.  I should have figured that out and documented it in the commit message.  I am doing that now.**

FWIW I have built and have been using (for over a month) a full workstation userspace (up to and including sway, emacs, mpv, alacritty, zathura, Firefox, Qutebrowser, and more) using this patch and libidn2 is the only package I have found that exhibits this strange behavior.  If there are any other packages that do this, we are already `autoreconfHook`ing those.  I recently rebased against `release-22.05` shortly after branch-off and built from there using this patch.  I'll switch back to `master` shortly.
