From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: merge equal packages using `outPath` attribute
Date: Wed, 31 Jan 2024 22:07:32 +0000
Message-ID: <223064.c1920058456@nixpkgs.nixlore.dev>
In-Reply-To: <223064@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064#issuecomment-1920058456
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   * `.drvPath`

This one is very much an implementation detail. It should not be required, and I doubt that it should be forwarded, because no normal expression needs it. Indeed `derivationOf` can recover it from an output, and do so correctly for multi-derivation packages (proposed; e.g. separate derivation for `.doc`).

>   * `.meta.outputsToInstall`, so that from `pkgs.hello` one knows which outputs to use (defaults to [not sure])

I believe `buildEnv` responds to this attribute.

>   * Maybe also `.outputName`

Not 100% clear what this one should mean. Output names of derivations are irrelevant. Output names of package attribute sets *may* be relevant for "rotating them" (should we call it that? selecting a different package output).

> If necessary we could have a `types.derivationOutputWith { ... }` with custom options

Or type intersection.

Currently type merging is mostly union-based (looking at `enum`), although nothing as simple can be said about module merging. Maybe we should accept that it's an ad hoc system and just let `package` merge by intersection rather than union.
Not sure if intersection really describes what we want, because again these aren't just types but more like functions as well.
Needs more thought; how canonicalization and crucially _projection_ can relate to the lattice of types.
