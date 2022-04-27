From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 13:27:52 +0000
Message-ID: <170550.c1111002983@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1111002983
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your quick responses @pimeys @superherointj. I have fixed the exact version problem. Thanks for pointing that out. Here is the current situation: 
Running: `./node_modules/.bin/prisma generate` yields the error
```console
Environment variables loaded from .env
Prisma schema loaded from prisma/schema.prisma
Warning Precompiled binaries are not available for nixos.
Error: Unable to require(`/nix/store/gvv3vbqx7sxb3va391bh8ps2p20axkc6-prisma-engines-3.12.0/lib/libquery_engine.node`)
 /nix/store/g02b1lpbddhymmcjb923kf0l7s9nww58-glibc-2.33-123/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/gvv3vbqx7sxb3va391bh8ps2p20axkc6-prisma-engines-3.12.0/lib/libquery_engine.node)
```
`./node_modules/.bin/prisma --version` errors in the same way.

(for whatever it's worth `ldd --version` reports `ldd (GNU libc) 2.34`)

`prisma generate` works but attempting to use the generated client yields the same `Library may be corrupt` as before.
