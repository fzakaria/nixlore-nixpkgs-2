From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Mon, 09 Jan 2023 19:29:26 +0000
Message-ID: <144747.c1376171601@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-1376171601
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tl;DR: I think to get away without patching `nixpkgs` you just need to use unppatched `fetchurl`.
> 
> Of course, but this used to work.

Just to clarify: what exactly you expect to work? I try to understand if it's one of:
- your exact snippet with both `glibc`+`nss_sss`
- or just any form of `glibc` override
- or something else/extra you have

My worry is that change things like that about `fetchurl` it's not a maintainable way to do the override.

`nss_sss` pulls in a lot of depends that can change in future `nixpkgs` iterations. `glibc` is not as volatile, but still it did get `python` as a depend recently.

> Adding autoreconfHook to openssl _and_ adding zlib to perl break the config.replaceStdenv feature, see Commit [3a78980](https://github.com/NixOS/nixpkgs/commit/3a7898036b21c896bdedc0815dda50ebecc3889a) where autoreconfHook is fixed.

Oh, that's quite an invasive change into `fetchurl` for something that is not enabled by default (I assume default bootstrap was fine on all targets). I'm not saying it's incorrect without looking at it much, but it's at least surprising we have to override packages like that when bootstrap Just Works. I would say that `fetchurl` should not accommodate `replaceStdenv` limitations and should only work for package build order defined by bootstrap packages (with small adjustments if it's natural to support them).

I would say that change should be reverted to simplify `fetchurl`. I understand it's a breakage.

To draw an analogy you hard to rewrap `binutils` and `gcc` for the same reason. They don't get rebuilt or reassembled for you by `replaceStdenv` or by `all-packages.nix`. That pierces a lot through `nixpkgs` internals. They are bound to break.

Or you could add an arbitrarily heavy package to `perl` and get even more complicated dependency loops to break.

> I've _just_ wanted to restore this feature I used since many years.

I'm not an expert but scarce documentation and implemntation of `replaceStdenv` implies it just replaces final set of packages in final `stdenv` after bootstrap and provides `gcc` wrapper as an example. That one is probably fine to override as `gcc` is overriden late in the `stdenv` rebuild queue. Note that it does not rebuild `glibc` for example and instead relies on existing one.

> Then we could discuss how to enhance the overriding of glibc from early stages (see #50329 and #129595)

Can you help me understand why `glibc` override is a different matter here? New `glibc`'s dependency does trigger circular dependencies in `fetchurl` here. Or I misunderstood all the issue here?

What are your thoughts? Should we still pursue complicating `fetchurl`? (or, maybe `replaceStdenv` itself to be more resilient against `fetchurl` change?)
