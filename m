From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Sun, 28 Mar 2021 23:13:39 +0000
Message-ID: <112083.c808975817@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#issuecomment-808975817
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidscherer That's an interesting project! It seems to be similar to [snack](https://github.com/nmattia/snack), although I'm not too familiar with that. I believe these solutions can become mainstream (in the Nix ecosystem) when they run inside [ret-cont recursive nix](https://github.com/NixOS/rfcs/pull/40), which solves the evaluation performance problem. Flakes may alleviate this, but not completely because its caching is too coarse. (getting a bit off topic; can switch to discourse to keep this thread focused)

Anyway, I'm glad you've found this PR!

> 1. Missing paths don't seem to always generate errors when they should.  `extend (empty ./.) [ ./does-not-exist ]` gives an empty directory rather than an error, and I think it's important that it fails.

Fixed generically in `toSourceAttributes`.

> 2. `extend` claims to accept SourceLike base but actually only accepts a Source.  For example `extend ./foo [ ./bar ]` gives "value is a path while a set was expected", but `extend (cleanSourceWith { src=./foo; }) [ ./bar ]` works as expected.  I think this is just because of a couple of stray references to `base` that should be `baseAttrs`.  I didn't audit other combinators for the same issue.

Fixed by using a `*Raw` suffix in a couple of places, making this implementation error harder to make.

> 3. `exclude` with the same type signature as extend but subtracting the sets of files would be very useful (for excluding individual directories and files; for excluding files by suffix; for inverting regular expressions).  At the moment I think the only recourse for these is `filter`

I fully agree that this would be useful, but I'm hesitant to implement it as part of this PR. `extend` was already a surprisingly deep rabbit hole.

> 4. Maybe `extend` should keep the name of the base?

Done. It wasn't appropriate for a `union`-like operation, but for `extend` it is.

> 5. I am not sure it is worth changing, but the lack of clean "top" and "bottom" members of Source and the consequent inability to union or intersect empty lists does hurt a little.  For example, below you will see an example where I map sourceFilesBySuffices over a (possibly empty) array of SourceLikes; the code isn't bad but it would be more elegant to apply sourceFilesBySuffices to the union/extension of all the sourcelikes.  I suppose you could make it so that union [] is a special "bottom" lacking a root or subpath, and make it an error to try to get an outPath for such a Source without first unioning it with something else.

Yeah, I've struggled with this. Ideally we'd only have algebraic combinators: a family of functions that all accept the same types they return. `union` can not behave like that for `[]`, while it has the name of a widely known algebraic operator. Indeed we could extend the type to allow this kind of failure, but that doesn't seem beneficial because of the apparent dilemma of how `outPath` should behave when it doesn't really exist. If we make it `null`, that value will propagate to functions that do not expect it and can not provide a helpful error message. If we make it throw an exception, it will be hard to consume it in cases where it can be handled. Exceptions can be caught, but it's better to use an extra attribute so we know in advance what is up. At this point we're adding a lot of complexity though, which I'm not sure whether it's worth it. Perhaps it's best to explore this in a follow-up PR.

For now, do you think it's feasible for you to use lists of sources in more places? Perhaps more places than you'd feel inclined to use them.

> 6. I now want similar combinators for other things like link farms!

Yes, there's probably something to be gained there. I don't know what a design for those would look like. Link farms seem to be more complicated than sources. I hope I'm wrong though :).

> I get the impression you prefer it to be encapsulated

Kind of. We usually can't hide things in Nix; only overcomplicate them. It's not high on my list of priorities.

> 7. In order to make my use case work, I had to look at .origSrc and .subpath (), and I had to write `getRelativePathFrom` [...].  What I'm doing is probably a little different from the use cases you imagined for sources, but I will go into a little detail in case it gives you any ideas.  (Alternatively, you might just want to embrace Hyrum's Law and live with the idea that all the members of the Source type are interface.)

Hyrum's law is spot on here, but I'd like to improve the experience by providing useful functions where it makes sense.

>     include_src = with lib.sources; [

Not sure if I should read much into this, but is this a list because it's a "nullable" source (as I also suggested in this comment) or for some other reason. Also, the naming convention is camel case, with exceptions for package names and other things that map to externally defined identifiers, such as RFC42 settings attributes.

>     (sourceFilesBySuffices src [ ".c" ".cpp" ".h" ".hpp" ".cc" ])

Do you accept `cxx`, `hxx`?

> `getRelativePathFrom`

This function kind of exists at both the `filesystem.nix` and `sources.nix` layers. The implementation seems a bit complicated. Did you see `commonPath`?

> and maybe something like that should be in lib since it looks at .origSrc and .subpath.

And it's generally useful.

> I'm not sure if there is something that could be added to the library to enable this that wouldn't boil down to exposing these. (Of course, mere getters would still preserve some ability to change representations.) A `getOriginalSourcePath = srclike: let src=toSourceAttributes srclike; in src.origSrc + (lib.concatStringsSep "/" ([""] ++ src.subpath))` together with getRelativePathFrom would serve my needs for .origSrc, but I would still need to look at subpath for similar reasons to why stdenv does.

I've added `getOriginalFocusPath` and `getSubpath`.
A function for resolving relative paths would be a good addition but I don't know if it's going to be part of this PR. The line count is already massive.

I've renamed `pointAt` to `focusAt`. It seems less ambiguous and it can be used as a noun or adjective which was helpful for `getOriginalFocusPath`.
