From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Thu, 26 May 2022 20:50:49 +0000
Message-ID: <168413.rc883072763@nixpkgs.nixlore.dev>
In-Reply-To: <168413.rc882504419@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev> <168413.rc882504419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#discussion_r883072763
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1021,6 +1021,21 @@ configurePhase() {
> [...]
>              fixLibtool "$i"
>          done
> +
> +        # replace `/usr/bin/file` with `file` in any `configure`
> +        # scripts with vendored libtool code.  Preserve mtimes to
> +        # prevent some packages (e.g. libidn2) from spontaneously
> +        # autoreconf'ing themselves
> +        CONFIGURE_MTIME_REFERENCE=$(mktemp configure.mtime.reference.XXX)

https://github.com/NixOS/nixpkgs/pull/168413/commits/43a087cacce9b4fd9e4bd965441320f06b9b35a6
