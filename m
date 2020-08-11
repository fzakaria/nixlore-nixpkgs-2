From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses-5's symlink approach to providing libtinfo.so is broken
Date: Tue, 11 Aug 2020 04:19:29 +0000
Message-ID: <89769.c671715302@nixpkgs.nixlore.dev>
In-Reply-To: <89769@nixpkgs.nixlore.dev>
References: <89769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89769#issuecomment-671715302
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ncurses does have a `--with-termlib` flag that will split libncurses and libtinfo, but I don't think we want this because some things might expect libtinfo symbols in ncursesw.
> 
> Debian, Ubuntu, Fedora, CentOS, and RHEL all build ncurses `--with-termlib=tinfo`, and also provide `libncursesw.so` as a file whose contents is
> 
> ```
> INPUT(libncursesw.so.6 -ltinfo)
> ```
> 
> rather than a symlink.
> 
> [sources.debian.org/src/ncurses/6.2-1/debian/rules/#L447](https://sources.debian.org/src/ncurses/6.2-1/debian/rules/#L447)
> [src.fedoraproject.org/rpms/ncurses/blob/f32/f/ncurses.spec#_213](https://src.fedoraproject.org/rpms/ncurses/blob/f32/f/ncurses.spec#_213)
> [git.centos.org/rpms/ncurses/blob/c8/f/SPECS/ncurses.spec#_224](https://git.centos.org/rpms/ncurses/blob/c8/f/SPECS/ncurses.spec#_224)

Looks like a good solution. They delete `libncurses{,w}.so`, are those symlinks in that case? Could patchelf get confused when it it find those linker scripts or will it always use a more specific `libncursesw.so.${version}` file?
