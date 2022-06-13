From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix static building on aarch64
Date: Mon, 13 Jun 2022 09:36:26 +0000
Message-ID: <174266.c1153697252@nixpkgs.nixlore.dev>
In-Reply-To: <174266@nixpkgs.nixlore.dev>
References: <174266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174266#issuecomment-1153697252
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It still builds both. Only when building static, the binaries will now depend on the archive rather than the shared object. (Earlier it tried to staticly link a shared object into binaries) Dynamic build is still happening exactly as earlier.

I don't think this works, because the pkgsStatic compiler generally can't produce dynamic objects.  When I try to build pkgsStatic.dtc with this PR, I get:

```
/nix/store/i7xh9qfp99l7xangrngw7v0w5bicsl47-aarch64-unknown-linux-musl-binutils-2.38/bin/aarch64-unknown-linux-musl-ld: attempted static link of dynamic object `libfdt/libfdt-1.6.1.so'
collect2: error: ld returned 1 exit status
```

Does it work for you?

> Environment variable is of course doable, but in this case it seemed redundant information.

The reason I think an environment variable would be useful (with a view to possibly upstreaming this patch) is that it allows the package builder to specify how the package should be built.  Using heuristics like checking CFLAGS works fine in a constrained environment like Nixpkgs, but won't necessarily do the right thing in other build environments upstream might want to support.  In Nixpkgs we frequently have problems building packages that use heuristics to try to figure out how to build, with no way to override them, that don't produce the right result in our build environment.
