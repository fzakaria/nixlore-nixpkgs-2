From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 16 Mar 2024 00:56:39 +0000
Message-ID: <178717.r1940855536@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#pullrequestreview-1940855536
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Aside from the comment above, I think this is ready and this might prove a good primitive.

That said, for the further steps... I'm wondering if we should ask `@grahamc` (introduced `streamLayeredImage`) or `@utdemir` (authors the `unnecessaryDrvs` line in git-blame) for a comment on `writeReferenceClosureToFile` versus `referencesByPopularity`?

- The latter could be extended to accept the same interface.
- I didn't read the code but I guess they're both dominated by the sort time.
- `writeReferenceClosureToFile` sorts by hashes and guarantees deterministic outputs but is very sensitive to perturbations.
- `referencesByPopularity` sorts by more persistent features so it should be less sensitive?
- `referencesByPopularity` and `dockerTools.streamLayeredImage` could be refactored to use lists of roots

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
