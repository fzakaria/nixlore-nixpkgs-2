From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Thu, 01 Jul 2021 19:32:36 +0000
Message-ID: <128749.c872498335@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-872498335
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Enforcement in Nix happens, but in a very narrow way. If you forget to update the hash, you will be using stale dependencies, unknowingly, until "hopefully" someone else tries to build it without your store or binary cache failing the fetcher, detecting the problem. Considering that these will end up on cache.nixos.org, these problems can linger for a long time.

This problem can be solved by adding the lock file to the dependencies as well and than diff the lock file from the fixed-derivation output with lock file delivered in the source.

> It's also worth considering that these store paths will duplicate a lot of files that are shared store paths in case of other solutions. (hard link optimization only applies to a local nix store; nix-copy-closure and other forms of distribution such as docker images are still affected)

Having thousands of node derivations also comes with a cost: evaluation memory and nixpkgs download/unpack size.

> 
> > The hashes in the examples have been updated.
> 
> We don't have a method for finding and updating these when a change logic inevitably requires this again. This is especially true when other projects call this function.
> 
> This might be alleviated somewhat by including a hash of relevant inputs in the `name`, forcing a new store path when those inputs change. However, the selection of those inputs is a trade-off between usability and correctness. Too many and you'll burden the user with unnecessary hash updates. Too few and we'll have reproducibility problems. This is not a choice we should have to make.
> 
> Specifically with npm we don't have to make this trade-off because it provides us with perfectly usable lock files that we can parse with Nix to fetch dependencies in a _reliably_ reproducible way.

Does not really scale in nixpkgs. Dependency trees are so large for the average nodejs package that the added file size is an not acceptable overhead to store all lock files in nixpkgs. Otherwise we would have switched tools like https://github.com/nix-community/yarn2nix or similar. We cannot use import from derivation because this would increase the evaluation time.
