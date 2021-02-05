From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 05 Feb 2021 18:19:30 +0000
Message-ID: <105026.c774202517@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-774202517
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know if it's the right way, but the following makes `xcbuild` work for me:

* https://github.com/bobrik/nixpkgs/commit/1fbbfd90a9fac631338d99ba673fdb8bc7edc2d3

I can make `developer_cmds` compile with that and `-fcommon` (`libutil` compiles with no changes):

* https://github.com/bobrik/nixpkgs/commit/ef084f1902bd88b8fd931d56863c9eeed1d4bad7

But then `Librpcsvc` falls apart with:

```
 rpcgen -h -o /private/tmp/nix-build-Librpcsvc-26-osx-10.11.6.drv-8/Librpcsvc-26/bootparam_prot.h /private/tmp/nix-build-Librpcsvc-26-osx-10.11.6.drv-8/Librpcsvc-26/bootparam_prot.x
error: unknown target triple 'unknown-apple-macosx10.16.0', please use -triple or -arch
```

Here `rpcgen` points at unwrapped `clang-cpp`.
