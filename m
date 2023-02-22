From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Wed, 22 Feb 2023 09:39:37 +0000
Message-ID: <217568.c1439706884@nixpkgs.nixlore.dev>
In-Reply-To: <217568@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#issuecomment-1439706884
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will not stop you from fixing it. But I do not think such fixes belong to `nixpkgs` and should be done upstream.

It really wouldn't be much of a fix; you'd merely declare the default + additional targets in `buildFlags`. Yes that is absolutely an upstream bug and they should fix it internally but that applies to many things we currently patch ourselves.

> I would say it's a good enough workaround to just make these cases faster. No need to penalize `nixpkgs` users for upstream faults. Calling `make` with and without `-j` is inconsistent. I would say `openssl` is a perfect example where it helps.

I generally agree but I fear doing so would mask the actual issue that should be worked around or at least reported.

Therefore, I'd advocate for this feature being handled the same as `enableParallelBuilding`; disabled by default unless `config.enableParallelInstallingByDefault` but enabled by default for select build systems that are known to handle it well and/or benefit from it.

Another unknown is whether this affects r13y (certain parallel builds have done so in the past) which is also why I'd prefer this being off by default.

> `ghc` is another example of heavyweight `make install`. `gcc` is yet another one. Both install many files and relink executables against target install directory.

That's great. My point is that this PR's merit should be measured by cases like that rather than (potentially, I haven't checked) broken build scripts.
