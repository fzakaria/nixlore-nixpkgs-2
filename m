From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix builds of my packages w/glibc-2.32
Date: Wed, 21 Oct 2020 17:39:00 +0000
Message-ID: <101240.c713740725@nixpkgs.nixlore.dev>
In-Reply-To: <101240@nixpkgs.nixlore.dev>
References: <101240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101240#issuecomment-713740725
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openxray` seems fine now, `cdesktopenv` breaks with the following error:

```
cde> /nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: ./ksh93/lib/libast.a(fmterror.o): in function `fmterror':
cde> /build/cde-2.3.2/programs/dtksh/ksh93/src/lib/libast/string/fmterror.c:102: undefined reference to `sys_nerr'
cde> /nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cde-2.3.2/programs/dtksh/ksh93/src/lib/libast/string/fmterror.c:102: undefined reference to `sys_errlist'
cde> collect2: error: ld returned 1 exit status
cde> make[3]: *** [Makefile:793: dtksh] Error 1
cde> make[3]: Leaving directory '/build/cde-2.3.2/programs/dtksh'
cde> make[2]: *** [Makefile:737: all] Error 2
cde> make[2]: Leaving directory '/build/cde-2.3.2/programs'
cde> make[1]: *** [xmakefile:734: all] Error 2
cde> make[1]: Leaving directory '/build/cde-2.3.2'
cde> make: *** [Makefile:61: World] Error 2
error: --- Error --- build-remote
```
