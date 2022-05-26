From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Thu, 26 May 2022 01:14:34 +0000
Message-ID: <168413.c1138036564@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1138036564
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that `libidn2` decides to "autoreconf itself" based on file modification times.  Therefore, simply ensuring that we do not change any file mtimes in `fixLibtool()` makes the changes to libidn2 unnecessary.

This is also a more general solution; if any other package does what `libidn2` does, then preserving mtimes will work there too without a package-specific fix.  This is certainly a possibility, since the culprit is [this line](https://github.com/autotools-mirror/automake/blob/f9fdcdfd0bab5964e1cf89e67e6483fb6db8c2b5/lib/am/configure.am#L34) in AutoMake's "MAINTAINER-MODE".

I also realized that `fixLibtool()` is called more than once -- it is invoked for every `ltmain.sh` file in the source tarball.  Therefore we should do the `configure`-patching before/after the loop which invokes `fixLibtool()`, rather than inside `fixLibtool()`.

In the push following this comment, I will:

1. Drop the commit which affected `libidn2/default.nix`.
2. Add a commit which
   - Preserves the mtimes of files upon which we invoke `sed -i`
   - Moves the `find ... -execdir sed -i` out of `fixLibtool()` and into the `if !dontFixLibtool then .. fixLibtool() .. fi` block.

If you have already reviewed this PR, you only need to re-review the [new commit](https://github.com/NixOS/nixpkgs/pull/168413/commits/e56e80622e897adcfc11aa129718d76db6c32509).

@Mindavi and @sternenseemann had already approved this PR prior to this change.  I have re-requested reviews from them; once they acknowledge/reapprove I will squash the PR down to a single commit.

Thanks again to @sternenseemann for [prompting me in his review](https://github.com/NixOS/nixpkgs/pull/168413#discussion_r881473254) to dig further into the libidn2 situation, which resulted in this PR becoming much cleaner and more robust.
