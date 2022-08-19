From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generated haskell packages include incorrect dependencies
Date: Fri, 19 Aug 2022 12:01:26 +0000
Message-ID: <187430.c1220592674@nixpkgs.nixlore.dev>
In-Reply-To: <187430@nixpkgs.nixlore.dev>
References: <187430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187430#issuecomment-1220592674
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in this case it looks like when generating the hackage nix expression it just _doesn't put in the mangled version of the library_ but instead makes it depend on the non-mangled one

This is to specifically avoid diamond-dependencies.  I wouldn't call this a "missing feature", but something that was actively engineered to work this way.

When I see a dependency list like:

```nix
({ mkDerivation, base, bytestring, Cabal, deepseq, directory
     , filepath, pretty, process, singletons, singletons-th, tasty
     , tasty-golden, template-haskell, text, th-desugar, turtle
     }:
     mkDerivation {
       pname = "singletons-base";
       version = "3.1";
...
```

I interpret this as saying that `singletons-base` needs `singletons-th`, but it doesn't specify anything about which version of `singletons-th` is necessary.  It is on the user to figure out a coherent package set with versions of packages that all work together.

> makes it really look like a bug instead of a missing feature

If you can come up with nice fix to this this "bug", we'd of course love to use it!  This is something that seems to frequently confuse people, so having something that works more reliably would be great.

I imagine you've seen `haskell.nix`?  Using their Cabal solver to generate a package set might be more what you're looking for?
