From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Thu, 02 Jun 2022 02:36:57 +0000
Message-ID: <168413.c1144355898@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1144355898
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aakropotkin, thank you again so much for fixing the upstream issue in libtool.  Let's be honest, this PR (#168413) is basically a hack.  Thanks to your work on libtool we will be able to revert this hack ~3-4 years from now instead of infinitely-many years from now.

> Shit is it writing `FILECMD=/definitely/evil/bin/file` as a hard coded path into people's source tarballs?

I believe you are referring to my comment upthread about other failure modes, where I wrote:

> If upstream authors set `FILECMD` when they run the autotools, whatever they set it to will get hardcoded into the vendored source tarball.

I swear that I experienced `FILECMD=/foobarbaz libtoolize; aclocal; autoconf` leaking "`/foobarbaz`"es into `./configure`, but I am unable to reproduce this, so I must have been imagining it.

However there are still some hardcoded `/usr/bin/file`s in `libtool` itself:

```
nix@moore:/nix/nixpkgs$ nix-build . -A libtool
/nix/store/cykvcas3pyipzmwvnskc0mb1x43nmdfs-libtool-2.4.7
nix@moore:/nix/nixpkgs$ rg /usr/bin/file /nix/store/cykvcas3pyipzmwvnskc0mb1x43nmdfs-libtool-2.4.7
/nix/store/cykvcas3pyipzmwvnskc0mb1x43nmdfs-libtool-2.4.7/share/libtool/build-aux/ltmain.sh
8543:               if /usr/bin/file -L $add 2> /dev/null |

/nix/store/cykvcas3pyipzmwvnskc0mb1x43nmdfs-libtool-2.4.7/bin/libtool
9064:               if /usr/bin/file -L $add 2> /dev/null |
```

Perhaps those don't matter.

> Oh jesus, the bootstrap paradox of `file` needing `file` is fun.

:)

> We'll resolve this, but honestly I might rewrite `magiccmd` ( the reason `file` is needed ) to use `read` to check file magic to avoid this whole mess:

That would be wonderful.  You'll need a bit more than the four "magic" bytes, but not much.  Reading the first nine bytes will give you the CPU, endianness, and ABI, which should be enough:

https://en.wikipedia.org/wiki/Executable_and_Linkable_Format#File_header
