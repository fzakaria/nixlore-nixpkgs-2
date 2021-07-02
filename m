From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing any gcc version also installs version 10 and defaults to the latter
Date: Fri, 02 Jul 2021 19:44:13 +0000
Message-ID: <127249.c873222535@nixpkgs.nixlore.dev>
In-Reply-To: <127249@nixpkgs.nixlore.dev>
References: <127249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127249#issuecomment-873222535
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lebel-louisjacob its actually worse than that, its happening for any gcc version. Can you amend your issue title?

```ShellSession
[manny@nixc3small:~]$ for v in 48 49 6 7 8 9 10 11; do echo want gcc$v; nix-shell -p gcc$v --run "gcc -v |& grep 'gcc version'; which gcc"; done
want gcc48
gcc version 10.3.0 (GCC) 
/nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/gcc
want gcc49
gcc version 10.3.0 (GCC) 
/nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/gcc
want gcc6
gcc version 10.3.0 (GCC) 
/nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/gcc
want gcc7
gcc version 10.3.0 (GCC) 
/nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/gcc
want gcc8
gcc version 10.3.0 (GCC) 
/nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/gcc
want gcc9
gcc version 10.3.0 (GCC) 
/nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/gcc
want gcc10
gcc version 10.3.0 (GCC) 
/nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/gcc
want gcc11
gcc version 10.3.0 (GCC) 
/nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/gcc
```
