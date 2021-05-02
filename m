From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] rhash: fix static build
Date: Sun, 02 May 2021 09:38:45 +0000
Message-ID: <121483.c830779805@nixpkgs.nixlore.dev>
In-Reply-To: <121483@nixpkgs.nixlore.dev>
References: <121483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121483#issuecomment-830779805
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Ericson2314 , my current issue is `ar: command not found`, looks like `pkgsStatic.stdenv.cc.bintools.bintools` exports commands that have the targetPrefix on each of them.
```
$ ls $(nix-build -A pkgsStatic.stdenv.cc.bintools.bintools)/bin
x86_64-unknown-linux-musl-addr2line  x86_64-unknown-linux-musl-c++filt  x86_64-unknown-linux-musl-gprof   x86_64-unknown-linux-musl-ld.gold  x86_64-unknown-linux-musl-objdump  x86_64-unknown-linux-musl-size
x86_64-unknown-linux-musl-ar         x86_64-unknown-linux-musl-dwp      x86_64-unknown-linux-musl-ld      x86_64-unknown-linux-musl-nm       x86_64-unknown-linux-musl-ranlib   x86_64-unknown-linux-musl-strings
x86_64-unknown-linux-musl-as         x86_64-unknown-linux-musl-elfedit  x86_64-unknown-linux-musl-ld.bfd  x86_64-unknown-linux-musl-objcopy  x86_64-unknown-linux-musl-readelf  x86_64-unknown-linux-musl-strip
```
