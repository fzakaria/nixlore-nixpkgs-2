From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Thu, 26 May 2022 05:04:14 +0000
Message-ID: <168413.rc882317746@nixpkgs.nixlore.dev>
In-Reply-To: <168413.patch.97c43828fb7e@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev> <168413.patch.97c43828fb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#discussion_r882317746
X-GitHub-Login: jtojnar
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

The latest version of libtool already has this fixed by our very own @aakropotkin, and I would say that when a package has pre-generated build scripts using ancient version of `libtool`, it likely uses other old macros as well so this might not be the only issue. Did you consider just forcing building for all packages, e.g. by running `make distclean`?

Though, I recognize that this might be hard due to bootstrapping, removing files that we are not able to generate from the tarball, different projects having [different `autogen.sh` styles](https://www.sourceware.org/autobook/autobook/autobook_43.html), not supporting autoreconf, so we might still want to go with this for the time being.
