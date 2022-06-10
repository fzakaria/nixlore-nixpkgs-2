From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/source-types.nix: remove redundant sourceType
Date: Fri, 10 Jun 2022 06:45:00 +0000
Message-ID: <175498.c1152022026@nixpkgs.nixlore.dev>
In-Reply-To: <175498@nixpkgs.nixlore.dev>
References: <175498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175498#issuecomment-1152022026
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sensibly tag a part-compiled-part-binary package without having fromSource. Sometimes the src file is literally a tarball with the source code ... and a directory full of dependencies as jars.

If you have the burning urge to classify different individual files within a tarball, you do it like this:

1. Delete the jars in `postUnpack`
2. Mark the package `meta.sourceProvenance = [ ]` since you deleted the non-source components.
3. Add a `fetchurl { ... meta { sourceProvenance = [ binaryBytecode ] } }` block with the same `url` as `src`.  Nix will only download the url once.

I have to say this is a pretty niche use case.  But it is representable nonetheless.


> > I think that the simplification proposed by this PR is _explicitly better_ (otherwise I wouldn't have opened it!)

> Except it still can't allow or disallow by-source-type without having to replicate the whole loop logic in the predicate function,

I'm having trouble understanding what you mean here.  Could you please give a concrete example of "replicate the whole loop logic in the predicate function"?  You mean replicating the 53-character string "`lib.lists.any (p: p!=lib.sourceTypes.binaryFirmware)`"?
