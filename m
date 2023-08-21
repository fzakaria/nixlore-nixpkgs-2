From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Mon, 21 Aug 2023 00:08:56 +0000
Message-ID: <250416.c1685435054@nixpkgs.nixlore.dev>
In-Reply-To: <250416@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#issuecomment-1685435054
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that it allows overriding the binaries, which isn't really possible with this approach, where just the package set is a scope.

I see. I suppose the key point here is that unlike lua/python/perl/etc, the binary part of texlive is not quite a monolithic package; where one would manipulate `python3` directly at the top level, here we need to reach inside `texlive`. Even worse, some binaries have sources that come from the packages themselves! Like `biber` for example. Clearly if we override the package, the binary must change in sync, so all of `texlive` really must be a single scope.

TL;DR we have to move `makeScope` up one level so that the scope includes `bin`. The remaining challenge, aside from splicing, is that `bin` is nested, but it should be easy to rewrite it as a function of `self` (in practice, of `self.bin`), so that the following
```nix
texlive.overrideScope (final: prev: { bin = prev.bin // { core = prev.bin.core.overrideAttrs { ...}; }; })
```
achieves the intended result.

Does the above make sense? (Code tomorrow probably, if you don't beat me to it.)
