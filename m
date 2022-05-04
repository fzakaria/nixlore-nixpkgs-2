From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: drop ncurses dep
Date: Wed, 04 May 2022 06:59:37 +0000
Message-ID: <171499.c1116987278@nixpkgs.nixlore.dev>
In-Reply-To: <171499@nixpkgs.nixlore.dev>
References: <171499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171499#issuecomment-1116987278
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux I have confirmed that this no longer depends on ncurses/libtinfo:

```console
$ nix-build -A purescript
/nix/store/3z9wwlwflfbwzbhqg6hw24d22kkgpbpc-purescript-0.15.0
$ readelf -d /nix/store/3z9wwlwflfbwzbhqg6hw24d22kkgpbpc-purescript-0.15.0/bin/purs 
Dynamic section at offset 0x2e0 contains 32 entries:
  Tag        Type                         Name/Value
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/vybkpg9gqy10d8pm17wz6x1ljrcsfn5d-zlib-1.2.12/lib:/nix/store/49l9zvr2gzb3nnh3jh5snr5bx3wcc75m-gmp-with-cxx-6.2.1/lib]
...
 0x0000000000000001 (NEEDED)             Shared library: [libz.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [librt.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libutil.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libdl.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libgmp.so.10]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
...
```
