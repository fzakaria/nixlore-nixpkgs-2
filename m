From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Fri, 15 Mar 2024 00:59:07 +0000
Message-ID: <178717.c1998714837@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-1998714837
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The name suggests that it only writes the references, but it writes the whole closure. While this is a pre-existing problem with `writeReferencesToFile`, we should really use a better name. (It surely caught me off guard: https://github.com/NixOS/nixpkgs/pull/178717/files#r1519520762)
> 
> Suggestion: `writeReferenceClosureToFile`
> 

As there are also `writeDirectReferencesToFile`, should we call it `writeReferenceClosureToFile` or `writeClosureReferencesToFile`?

> We could then also start deprecating `writeReferences`, which caused all this, but that doesn't have to be done in this PR.

How about deprecating `writeReferencesToFile` in favor of `writeReferenceClosureToFile`, and re-implement `writeDirectReferencesToFile` to accept a list of paths?

Update: Just proceeded with the replacement. We could roll back anytime we want.
