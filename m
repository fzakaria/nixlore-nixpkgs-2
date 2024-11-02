From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A function `rebuildDependencyClosure` that produces an efficient closure for offline rebuilds
Date: Sat, 02 Nov 2024 21:41:03 +0000
Message-ID: <180529.c2453169104@nixpkgs.nixlore.dev>
In-Reply-To: <180529@nixpkgs.nixlore.dev>
References: <180529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180529#issuecomment-2453169104
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case of RFC 92 dynamic derivations:

- Getting the `inputDrvs` from a normal derivation that has dependencies using `outputOf`, those are "derivable paths" and can be returned just fine
- Getting the `inputDrvs` from a derivation that is itself an `outputOf` another derivation, this would constitute IFD, as it reads from an output. Users of this new function will want to avoid that. In principle the base derivation should be good enough, but if the base derivation produces FODs, those won't be visible to the `rebuildDependencyClosure` implementation, which could be a problem if the set of FODs in `new` is not a subset of those in `old`, and the purpose of the closure is offline rebuilds.

I don't know how much of a problem that would be, but if we come up with a stable protocol for ingesting derivations, we actually have the tech to do "recursive nix"-style FODs dynamically to cover this for the quasi-offline use case: hermetic building and testing in the Nix sandbox.

Perhaps then, to avoid IFD and recursive-nix-like weirdness, it should be something in the builder after all?
