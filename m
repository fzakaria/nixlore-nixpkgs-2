From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Wed, 06 Oct 2021 08:52:53 +0000
Message-ID: <140701.c935778219@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-935778219
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Is this sufficient to perform a proper build?_

I would assume you tried, but we'll need to know.



> * Yarn will do it afterwards anyways, but better catch it earlier.

Is this part of the FOD? Otherwise it's ineffective.



> * We might want to check the hash of tarballs we downloaded.

If you check early, you can retry. Also failing early is helpful when fetchYarnDeps takes a long time. It'd be bad when downloads are failing slowly, because that could make the fetcher take a very very long time to fail. It's also irresponsible from a distributed systems perspective. If the load is too high and a service starts to fail, clients should back off. The only (responsible) thing we can do is fail early.



> * Maybe add the yarn.lock file to the output

This is convenient but adds the risk of minute changes to the lockfile to break the FOD, in a way we can't detect, because we don't have a hash for the lock file. It does not make the FOD more powerful, so I recommend to wire that file into the build independently of the FOD.
Granted, in many cases you could probable guarantee that it does not change _by itself_ but that doesn't take into account the human factor. We do need to update dependencies and expressions every now and then, which shouldn't require a deeper understanding of this fetcher than necessary.



> * Maybe add the yarn.lock file to the output [...] this is partially redundant since yarn would most likely fail

It must do so in the FOD, otherwise we can't get any info out about the mismatch, except a useless combined hash.





> * Write tests

Use https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-invalidateFetcherByDrvHash for success cases.

Testing failures is harder, but can be done with `nixosTest`.

"passthru.tests" on functions via OfBorg is an open problem. `callPackage` produces a callable attrset (`.__functor`) so we can just `// { tests = ... }` onto that, but `nix-build` doesn't let you build it, whereas the experimental `nix build` does. OfBorg follows the `nix-build` behavior. See https://github.com/NixOS/nixpkgs/pull/136022
