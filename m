From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spago: 0.20.8 -> 0.20.9
Date: Thu, 05 May 2022 04:28:35 +0000
Message-ID: <171604.c1118149636@nixpkgs.nixlore.dev>
In-Reply-To: <171604@nixpkgs.nixlore.dev>
References: <171604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171604#issuecomment-1118149636
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is building on Linux at least, so I'll go ahead and merge in.

----------------------------------------------

Not sure if anyone would be interested, but since the static compilation stuff in the Haskell package set is working well, you can also easily get a statically-compiled `spago`:

```console
$ nix-build -A pkgsStatic.spago
...
/nix/store/5shp7gzrca7i0gg00is9vjj6vgala0vr-spago-static-x86_64-unknown-linux-musl-0.20.9
$ file /nix/store/5shp7gzrca7i0gg00is9vjj6vgala0vr-spago-static-x86_64-unknown-linux-musl-0.20.9/bin/spago
spago: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, stripped
$ /nix/store/5shp7gzrca7i0gg00is9vjj6vgala0vr-spago-static-x86_64-unknown-linux-musl-0.20.9/bin/spago --version
0.20.9
```
