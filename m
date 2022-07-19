From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: muslcross for ppc64le target
Date: Tue, 19 Jul 2022 06:31:01 +0000
Message-ID: <182000.c1188652637@nixpkgs.nixlore.dev>
In-Reply-To: <182000@nixpkgs.nixlore.dev>
References: <182000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182000#issuecomment-1188652637
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `musl-power` target do what you need?

```
$ nix build nixpkgs#pkgsCross.musl-power.hello
$ file ./result/bin/hello
./result/bin/hello: ELF 64-bit LSB pie executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/cmdgpvrffy2yirpxwzbjzy1hdggjhy3q-musl-powerpc64le-unknown-linux-musl-1.2.3/lib/ld-musl-powerpc64le.so.1, not stripped

$ LANG=C qemu-ppc64le result/bin/hello
Hello, world!
```
