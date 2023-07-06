From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gccWithoutTargetLibc: if glibc, enable threads and pass headers
Date: Thu, 06 Jul 2023 18:53:09 +0000
Message-ID: <241208.c1624164228@nixpkgs.nixlore.dev>
In-Reply-To: <241208@nixpkgs.nixlore.dev>
References: <241208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241208#issuecomment-1624164228
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: so, this does fix #213453, and it does work on `x86_64` and `aarch64`.  Unfortunately it pretty much doesn't work on any other architecture.

Apparently being able to `./configure` without a targetPlatform compiler is a fairly new feature for `glibc` and it has only been implemented on the popular platforms.  So I don't think this PR will ever be undraftified (and, because of that, I am unlikely to hunt down the OfBorg eval failure although I can rebuild my whole userspace without hitting it).

After much digging around in the guts of `glibc` I think I've found a better solution: right now we use the `libgcc` from the *first-stage* `gcc` (aka `gccWithoutTargetLibc`).  That `libgcc` is missing the unwinder.  All we need to do is use the `libgcc` from the *final* gcc instead.

There are two ways to do this:

1. The easy way: add an extra recompile of glibc for `pkgsCross.*.stdenv`.  This is simple enough that it might be backport-eligible.

2. The better way: use a technique similar to `patchelf --add-rpath` to update the pointer in `glibc`.  Of course the pointer-updated `glibc` would be a new derivation with a new outpath, but unlike in the "easy way" it wouldn't require any compiling.  Most importantly, it is a change which could be applied to both `pkgsCross.*.stdenv` *and also* to native-stdenv.  This will take time, testing, and have to go through staging.  We can't use `patchelf` since the "pointer" isn't an ELF `DT_NEEDED`, but it is a simple string in the static-data section of `ld.so`.

So to summarize:

1. This PR is 99%-likely to be abandoned.
2. I will write a PR for strategy 1 above in the next week or two, and if merged propose it for backporting.
3. I will write another PR which reverts strategy 1 and implements strategy 2 sometime in the next few months.  This PR will *not* be proposed for backporting to 23.05.
