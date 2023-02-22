From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Wed, 22 Feb 2023 20:02:15 +0000
Message-ID: <217568.c1440722081@nixpkgs.nixlore.dev>
In-Reply-To: <217568@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#issuecomment-1440722081
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I will not stop you from fixing it. But I do not think such fixes belong to `nixpkgs` and should be done upstream.
> 
> It really wouldn't be much of a fix; you'd merely declare the default + additional targets in `buildFlags`. Yes that is absolutely an upstream bug and they should fix it internally but that applies to many things we currently patch ourselves.

If we enable parallel installs by default you would not need to do even that. Which sounds like a nice decrease in maintenance burden.

> > I would say it's a good enough workaround to just make these cases faster. No need to penalize `nixpkgs` users for upstream faults. Calling `make` with and without `-j` is inconsistent. I would say `openssl` is a perfect example where it helps.
> 
> I generally agree but I fear doing so would mask the actual issue that should be worked around or at least reported.

I don't think we have any signal today that we will lose by enabling install parallelism.

> Therefore, I'd advocate for this feature being handled the same as `enableParallelBuilding`; disabled by default unless `config.enableParallelInstallingByDefault` but enabled by default for select build systems that are known to handle it well and/or benefit from it.

Why is already used  `config.enableParallelInstallingByDefault` not enough? If the package can handle build parallelism there should be a high chance of handling install parallelism at least in most cases.

> Another unknown is whether this affects r13y (certain parallel builds have done so in the past) which is also why I'd prefer this being off by default.

Why is it relevant here? If parallel builds break reproducibility then we fix the reproducibility issue one way or another. Why mask it? Note that it is not as drastic as as breaking package build. I would expect packages to fail the build be a more common issue that introduce output non-determinism.

> > `ghc` is another example of heavyweight `make install`. `gcc` is yet another one. Both install many files and relink executables against target install directory.
> 
> That's great. My point is that this PR's merit should be measured by cases like that rather than (potentially, I haven't checked) broken build scripts.

I don't see a big difference in those. Both can do more or do less in `make install` as long as it produces needed outcome.
