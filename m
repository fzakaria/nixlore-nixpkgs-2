From: "tervis-unikie" <tervis-unikie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix static building on aarch64
Date: Tue, 14 Jun 2022 06:24:15 +0000
Message-ID: <174266.c1154766582@nixpkgs.nixlore.dev>
In-Reply-To: <174266@nixpkgs.nixlore.dev>
References: <174266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174266#issuecomment-1154766582
X-GitHub-Login: tervis-unikie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this works, because the pkgsStatic compiler generally can't produce dynamic objects. When I try to build pkgsStatic.dtc with this PR, I get:

Well at least the dtc makefile builds both .so and .a for libfdt regardless whether building static or not.

> ```
> /nix/store/i7xh9qfp99l7xangrngw7v0w5bicsl47-aarch64-unknown-linux-musl-binutils-2.38/bin/aarch64-unknown-linux-musl-ld: attempted static link of dynamic object `libfdt/libfdt-1.6.1.so'
> collect2: error: ld returned 1 exit status
> ```

Hmm, that is what I get without this patch.
 
> Does it work for you?

Well, if it had not worked for me, there wouldn't be a PR.
But I have not tested it since I made the PR, I will retest.

> The reason I think an environment variable would be useful (with a view to possibly upstreaming this patch) is that it allows the package builder to specify how the package should be built. Using heuristics like checking CFLAGS works fine in a constrained environment like Nixpkgs, but won't necessarily do the right thing in other build environments upstream might want to support. In Nixpkgs we frequently have problems building packages that use heuristics to try to figure out how to build, with no way to override them, that don't produce the right result in our build environment.

Fair enough, I will look into it.
