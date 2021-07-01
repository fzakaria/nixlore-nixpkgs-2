From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Thu, 01 Jul 2021 09:24:38 +0000
Message-ID: <128749.r697021959@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#pullrequestreview-697021959
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Reproducibility is enforced both in npm (lock file) and Nix (hash of final output).

Enforcement in Nix happens, but in a very narrow way. If you forget to update the hash, you will be using stale dependencies, unknowingly, until "hopefully" someone else tries to build it without your store or binary cache failing the fetcher, detecting the problem. Considering that these will end up on cache.nixos.org, these problems can linger for a long time.
It's also worth considering that these store paths will duplicate a lot of files that are shared store paths in case of other solutions. (hard link optimization only applies to a local nix store; nix-copy-closure and other forms of distribution such as docker images are still affected)

> The hashes in the examples have been updated.

We don't have a method for finding and updating these when a change logic inevitably requires this again. This is especially true when other projects call this function.

This might be alleviated somewhat by including a hash of relevant inputs in the `name`, forcing a new store path when those inputs change. However, the selection of those inputs is a trade-off between usability and correctness. Too many and you'll burden the user with unnecessary hash updates. Too few and we'll have reproducibility problems. This is not a choice we should have to make.

Specifically with npm we don't have to make this trade-off because it provides us with perfectly usable lock files that we can parse with Nix to fetch dependencies in a _reliably_ reproducible way.
