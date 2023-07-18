From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: build wheels in separate derivation
Date: Tue, 18 Jul 2023 09:26:23 +0000
Message-ID: <170577.c1639866770@nixpkgs.nixlore.dev>
In-Reply-To: <170577@nixpkgs.nixlore.dev>
References: <170577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170577#issuecomment-1639866770
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW today I found another use case for this: python circular dependencies.

Here you have an issue from the past where this was a problem for nix: https://github.com/mkdocstrings/mkdocstrings/issues/376

Today I'm hitting it in other project.

The truth is that it's not a problem for python resolvers because they split the build dependencies from the runtime ones. Thus, for building, it won't have circular dependencies; it's usually just setuptools, hatchling, poetry-core, etc. However, for runtime, circulars aren't a problem because all is already built, so you just have to put them all together in the same env.

I guess splitting build and runtime deps in nixpkgs just like pypi does would let us safely support circular dependencies.
