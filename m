From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Sun, 31 Jul 2022 08:57:33 +0000
Message-ID: <170215.rc933952305@nixpkgs.nixlore.dev>
In-Reply-To: <170215.rc933326563@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev> <170215.rc933326563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#discussion_r933952305
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
> @@ -26,6 +26,17 @@ stdenv.mkDerivation {
> [...]
> +  passthru = {
> +    # This patch is used by multiple other packages (currently:
> +    # gnused, gettext) which contain vendored copies of gnulib.
> +    # Without it, compilation will fail with error messages about
> +    # "__LDBL_REDIR1_DECL" or similar on platforms with longdouble
> +    # redirects (currently powerpc64).  Once all of those other
> +    # packages make a release with a newer gnulib we can drop this
> +    # patch.

Unfortunately no.  Gnulib's vendoring works similarly to autoconf, but it's a separate system; they have their own tool [`gnulib-tool`](https://www.gnu.org/software/gnulib/manual/html_node/Gnulib-Basics.html) that does something similar to what `autoreconf` does.

I did at one point consider writing a `gnulibToolHook` analogous to `autoreconfHook`.   However:

* The situation with gnulib is much hairier: they don't have numbered versions/releases, and there is a very complex API between gnulib and the gnulib-using code.  This API doesn't have version numbers either.  So it's quite a bit worse than the situation with autoconf where we keep a dozen-ish versions around... with gnulib every git commit is potentially a backwards-incompatible ugprade.

* `gnulib-tool` is just part of the "re-vendoring" process; many projects seem to have project-specific maintainer scripts that need to be used to invoke `gnulib-tool`.  In some cases (`gettext`) I was unable to find the script that upstream uses to do the vendoring and make a release tarball.

My impression is that gnulib is sort of a relic left over from the days when the vast majority of UNIXes were closed-source.  All uses of gnulib I'm aware of were introduced into their host package more than 20 years ago.

At this point I think gnulib is basically a large mass of code that had been copy-and-pasted into about a dozen different projects, which was then factored back out of those projects in order to have a single place where fixes can be applied.  I don't think that having any more projects add gnulib is encouraged; it might even be *dis*couraged.
