From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sile: 0.10.4 -> 0.10.9
Date: Sat, 18 Jul 2020 15:17:45 +0000
Message-ID: <92152.c660497733@nixpkgs.nixlore.dev>
In-Reply-To: <92152@nixpkgs.nixlore.dev>
References: <92152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92152#issuecomment-660497733
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. I'll PR you there once I'll get something working.

You don't need to PR anything, you have write access to the branch (sile-0.10.5) *this* PR is reading from, you can just push directly too it.

> We are not limited to pure git snapshots of course. Almost all standard GNU packages we ship are built from the releases that include a premade `./configure` script. We also have hooks that enable building autoconf based projects by running either `./bootstrap.sh` & friends. However, I tried pretty hard to use these scripts and to build sile straight from git, but it didn't work out.

I'm a little surprised to hear this. I build it from git all the time, our CI system builds it from git, other distro packages have been known to build it from git, etc. There shouldn't be *too* much to it.

1. First, you have to supply your own copy of the libtexpdf source tree. Since this is a Git module it's not part of the archive. Eventually this will be an external system library dependency checked by configure instead of just assuming it, we just haven't gotten there yet. For now it's distributed in the source build or you can get it yourself if you want to use the archive snapshots.

2. If by "pure git" you mean a the archive snapshot rather than a clone (i.e. no history) you also have to supply version information:

    ```
    echo 0.10.5 > .tarball-version
    ```

3. After that the same steps apply whether using a git clone or a snapshot archive:

    ```
    ./bootstrap.sh
    ./configure --with-system-luarocks
    make
    ```

    Note I do this on Arch Linux all the time which has automake-1.16.

I just added hints about all this stuff to the output of `./bootstrap.sh`, that might help future people that try the stunt of not using source packages.


> Hence I'd conclude it's not worth the effort. FYI, @r-ryantm also updates packages based on information from repology - meaning that it might be possible for you to only worry about updating sile for your distro alone, and it will then pick up the update based on information from there.

That's fine too, I'm happy with that flow if it works. I update Arch Linux AUR packages usually within minutes, repology picks them up by the next day.

> Great. I tried building 0.10.7 with automake 1.15 and interestingly it failed with:
> 
> ```
> WARNING: 'automake-1.15' is probably too old.
>          You should only need it if you modified 'Makefile.am' or
>          'configure.ac' or m4 files included by 'configure.ac'.
>          The 'automake' program is part of the GNU Automake package:
> ```

This is still baffling to me. I'm testing with automake-1.16 locally and don't have this issue.

> Ideally, release tarball should not need automake & autoconf at all, but it's not big deal that you do.

As far as I know, we already don't need automake to build the release tarballs, they come with the stuff automake puts in `make dist` to enable building without itself! You only need automake for git clone or archive snapshot builds.

If there is something I'm doing wrong I'd be happy to fix it, I just don't see it yet.

> Feel free to decide what ever you want for 0.10.8 and to ping me to test it.

I just pushed the bootstrap hints I mentioned and fixes for a several problems BSD builds were running into. If you get a chance to try building from *master* soon before I tag 0.10.8 then great, if not no big deal.

P.S. The next release will have automake 1.16 artifacts because Github‌ Actions have Focal images now so I updated from Bionic.
