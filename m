From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.libuv fails to build
Date: Wed, 31 Aug 2022 21:26:27 +0000
Message-ID: <189180.c1233437895@nixpkgs.nixlore.dev>
In-Reply-To: <189180@nixpkgs.nixlore.dev>
References: <189180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189180#issuecomment-1233437895
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was instructed to add a patch in the related issue and run the test, which I tried to do like so

1. Find the source for the derivation that was failing and copy it somewhere writeable

```
$ nix repl "https://github.com/NixOS/nixpkgs/archive/23028550cf3064f519bb302361c9500ebc837f92.tar.gz"
warning: future versions of Nix will require using `--file` to load a file
Welcome to Nix 2.10.3. Type :? for help.

Loading installable ''...
Added 17089 variables.
nix-repl> pkgsStatic.libuv.src.outPath
"/nix/store/61k994863013giis21bfzwwsf6nr9l87-source"
nix-repl> :q

$ cp -R /nix/store/61k994863013giis21bfzwwsf6nr9l87-source /tmp/libuv
$ nix-shell "https://github.com/NixOS/nixpkgs/archive/23028550cf3064f519bb302361c9500ebc837f92.tar.gz" -A pkgsStatic.libuv
$ cd /tmp/
$ chmod -R u+rw libuv
$ sh autogen.sh
$ ./configure
$ make -j
```

But I got a different error:

```

/nix/store/c3qpvp6s9bbskqsay1q3snabqls544w7-x86_64-unknown-linux-musl-binutils-2.38/bin/x86_64-unknown-linux-musl-ld: /nix/store/ym1418bazp23rqg9l43kqzhvv2cdibby-x86_64-unknown-linux-musl-stage-final-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-musl/11.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
/nix/store/c3qpvp6s9bbskqsay1q3snabqls544w7-x86_64-unknown-linux-musl-binutils-2.38/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
collect2: error: ld returned 1 exit status
make: *** [Makefile:1784: libuv.la] Error 1
```

I guess this means my nix-shell environment is different from the one with nix-build somehow.

I'm not sure how to further debug this.
