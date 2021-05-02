From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sun, 02 May 2021 08:43:59 +0000
Message-ID: <121425.c830773389@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#issuecomment-830773389
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean like, hash was generated on `x86_64-linux`, and a mac user tried to use it, they would likely get a hash-mismatch on non-pure python wheels.

Pip allows to set `--platform` which we can use to make the output independent of the buildPlatform.
This only works for wheel releases, though.
Please see bda06302cd1454488fb6c31b0ff74cefaee0f83e (EDIT: and 4ecd8cbad23f66fb96ff27436cf3abe381c4e22d). I added two arguments `targetSystem` and `binaryOnly`.
`targetSystem` is intended to receive a constant string like "x86_64-linux".
It refuses to evaluate if targetPlatform != buildPlatform to prevent the scenario you mentioned.

Only if `binaryOnly = true` is set, it allows to evaluate on a buildPlatform other than the targetPlatform. In this case, the correct pip flags are set so the fetcher result will be independent of the buildPlatform.


> This is fantastic! Implementation and trade-offs with FOD are LGTM to me.
> 
> I mostly have a question: is it possible to use `pip wheel` instead of `pip download` here?

I guess we could, but as of my understanding, the more logic we put into a FOD, the higher the risk of irreproducible results. I think the fetcher should only contain the minimum logic that get's the files downloaded. Everything else should happen in later phases.



> I can understand the convenience, however, I do not think we should have this in Nixpkgs. The problem with this, as well as the Rust and Go examples you gave, is that the semantics to fetch the artifacts not trivial is. It won't be trivial to put items in a cache, so Nix can then fetch from them. For reproducibility this aspect is important as well. It is also the reason the Rust and Go functions should be replaced with those that have simpler fetching semantics.

I can see that using that fetcher for packages in nixpkgs might not be the way to go. But if it is useful for downstream scenarios, wouldn't nixpkgs still be a good place to maintain this? Or would you be worried about it slowly creeping in over time, since people see it is there? We could make a comment in the docs: "Do not commit derivations to nixpkgs which use this function."
