From: "davidscherer" <davidscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Mon, 29 Mar 2021 02:02:15 +0000
Message-ID: <112083.c809015444@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#issuecomment-809015444
X-GitHub-Login: davidscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried the latest commit, and didn't notice any regressions in my stuff.

> ret-cont recursive nix

Interesting.  Yes, I can get significant parallelism *within* the preprocessing build step by preprocessing each module in parallel and so the evaluation performance doesn't *seem* like a fatal problem for building my team's own software (I'm not far enough along to even be sure of that), but I suspect you would need more parallelism if you suddenly had the upstream of everything in nixpkgs wanting to build this way.  I think it makes sense for Nix to support dynamic build graphs more efficiently in one way or another.

(I've thought about using some kind of metadata to identify derivations that will be used for IFD, so an explicit pre-build step can get them built eagerly to avoid blocking evaluation... but that is obviously a limited solution)

> Indeed we could extend the type to allow this kind of failure, but that doesn't seem beneficial because of the apparent dilemma of how outPath should behave when it doesn't really exist

I would vote for outPath throwing - the idea is that such Sources are only permitted as parameters to certain other combinators, and should eagerly die if they are seen anywhere else.

Maybe you could go even farther than top and bottom, and be able to implement `not` (of course the complement of any normal source can't be put in the store, but it can presumably be intersected).  I'm speculating here, though: what you have now is very useful and I personally want it merged so I can use it.

> For now, do you think it's feasible for you to use lists of sources in more places? Perhaps more places than you'd feel inclined to use them.

Yes, I've been able to work around this fine so far.

> is this a list because it's a "nullable" source (as I also suggested in this comment) or for some other reason.

The main reason it's a list is not for optionality but because the focus (+1 for a term that can be a noun, my own documentation just got less awkward) of each source in the list becomes an include directory in that all_include_dirs calculation.  From the user perspective, if you pass `includeSrc = [ ../foo ../bar ]` then you can `#include "foo.h"` instead of `#include "../foo/foo.h"`.  The focus mechanism allows you to manipulate this if you need to (usually with `reparent`), without requiring the list of include directories to (frequently) be duplicated in a difficult to verify way, but there needs to be more than one focus, so it makes sense to pass a list rather than a union.

> Also, the naming convention is camel case

oops, my brain no longer even sees the different ways of escaping word boundaries in identifiers

> cxx, hxx

Sure, why not

> getOriginalFocusPath and getSubpath

With these my use of the attributes of Source seems to be reduced to getRelativePathFrom.  

> [getRelativePathFrom] kind of exists at both the filesystem.nix and sources.nix layers

The reason I would prefer to have something like it in sources (as opposed to filesystem or elsewhere) is because its ability to throw an error if the path isn't inside the source's root seems like an important safeguard.  A general purpose relative path generator for paths would happily generate relative paths navigating between nix store paths, out of the nix store and into your home directory and vice versa... it seems like a footgun even if it generates the exact same result in every non-error case.

> The implementation seems a bit complicated. Did you see commonPath?

I certainly can't claim my implementation is optimal or even that I am aware of all the library functions I could be using.  If I had seen a removeCommonPath that returned the *tail* of each path, I might have tried to use it, but even then converting to strings early makes things more awkward for generating `..` components.  Feel free to make me look dumb by supplying a simple implementation that is equivalent :-)
