From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't include drvs in disallowedRefs as build-time deps.
Date: Wed, 01 Feb 2023 18:42:45 +0000
Message-ID: <211783.c1412544329@nixpkgs.nixlore.dev>
In-Reply-To: <211783@nixpkgs.nixlore.dev>
References: <211783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211783#issuecomment-1412544329
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Finally after more Nix and NixOS releases, change the default of `derivationSemantics` to `1`, so that the new semantics are the default

No, that's an unnecessary breaking change. `stdenv.mkDerivation` hides this from users, so there's virtually nothing to be gained from this break, yet we lose the ability to import ancient nixpkgs, which is one of our unique selling points.

> We should be brave enough to deprecate problematic behavior, otherwise these problems will never be fixed.

Deprecate yes, remove no. A subtle difference until it punches you in the face while you're trying to get some old software to work.

> If you want this to be more expressive you can also do something like `__semantics.depCheckDeps = "include" | "exclude"`

I think it'd be ok for supposedly easy changes like this to be linearized into a single `__edition` int and perhaps not even have an individual flag.
If we'd do this often and exclusively in the way you suggest, we'd end up with a bunch of unnecessary bloat in each .drv file. Not the end of the world, but it is a cost that is multiplied.
