From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Tue, 25 Apr 2023 09:27:24 +0000
Message-ID: <227560.c1521467916@nixpkgs.nixlore.dev>
In-Reply-To: <227560@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#issuecomment-1521467916
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.loongarch64-linux.hello` passes, nice.

I've added the patches for building and running `pkgsCross.loongarch64-linux.nix`. I still think it would be better for `gnugrep` to upgrade to version 3.8+ (#228535), though.

@ofborg build pkgsCross.loongarch64-linux.nix 

```bash
$ file result/bin/nix
result/bin/nix: ELF 64-bit LSB pie executable, LoongArch, version 1 (SYSV), dynamically linked, interpreter /nix/store/5i7srpc3x5yrmsaygfg1cpr4q02y758c-glibc-loongarch64-unknown-linux-gnu-2.37-8/lib/ld-linux-loongarch-lp64d.so.1, BuildID[sha1]=64b062e2172e0bcc0962dc16de8064e4274eb783, for GNU/Linux 5.19.0, not stripped

$ result/bin/nix --version
nix (Nix) 2.13.3
```
