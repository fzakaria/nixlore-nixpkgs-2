From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Wed, 22 Feb 2023 08:03:12 +0000
Message-ID: <217568.c1439581447@nixpkgs.nixlore.dev>
In-Reply-To: <217568@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#issuecomment-1439581447
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a package build is doing anything other than installing files in the installPhase, that smells to me that it's building some previously unbuilt target that should have been built in the buildPhase but wasn't. Your example might be _building_ the docs as a dependency of the install.
> 
> The correct fix in that case would be to explicitly build all targets that are to be installed rather than accelerating builds in the installPhase.

I will not stop you from fixing it. But I do not think such fixes belong to `nixpkgs` and should be done upstream. I would say it's a good enough workaround to just make these cases faster. No need to penalize `nixpkgs` users for upstream faults. Calling `make` with and without `-j` is inconsistent. I would say `openssl` is a perfect example where it helps.

> Now of course there might still be a benefit to installing in parallel (I would expect there to be one) but that should be evaluated independently of the coincidental fix to the potential issue above.

`ghc` is another example of heavyweight `make install`. `gcc` is yet another one. Both install many files and relink executables against target install directory.
