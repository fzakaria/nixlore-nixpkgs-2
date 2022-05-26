From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Thu, 26 May 2022 06:29:31 +0000
Message-ID: <168413.rc882357745@nixpkgs.nixlore.dev>
In-Reply-To: <168413.rc882317746@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev> <168413.rc882317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#discussion_r882357745
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1021,6 +1021,21 @@ configurePhase() {
>              echo "fixing libtool script $i"
>              fixLibtool "$i"
>          done
> +
> +        # replace `/usr/bin/file` with `file` in any `configure`
> +        # scripts with vendored libtool code.  Preserve mtimes to
> +        # prevent some packages (e.g. libidn2) from spontaneously
> +        # autoreconf'ing themselves

> The latest version of libtool already has this fixed by our very own @aakropotkin

Yes I know, I wrote [the PR](https://github.com/NixOS/nixpkgs/pull/167071) that bumped the version in nixpkgs!

It is wonderful that libtool 2.4.7 no longer forces `/usr/bin/file` to be hardcoded.  Unfortunately it does not fix the entire problem.  Here are the two remaining failure modes:

1. If upstream authors set `FILECMD` when they run the autotools, whatever they set it to will get hardcoded into the vendored source tarball.
2. If the source tarball was produced with libtool<=2.4.6.  This is 100% of all upstream software released before 2022-Mar-17.

> ancient version of `libtool`

I guess if "ancient" means "more than [two months old](https://savannah.gnu.org/forum/forum.php?forum_id=10139)"...

> Did you consider just forcing building for all packages, e.g. by running make distclean?

If you mean adding `autoreconfHook` then yes, that was one of the first things I tried.  Unfortunately if you blindly `autoreconfHook` every package you get tons of failures because they only work when `autoreconf`ed with exactly the version that the original author used.  Here is [a great example of the breakage](https://github.com/NixOS/nixpkgs/pull/163401#issuecomment-1072040524).
