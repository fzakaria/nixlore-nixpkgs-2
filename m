From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Tue, 11 Oct 2022 23:50:42 +0000
Message-ID: <112083.c1275411413@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#issuecomment-1275411413
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

The overview looks good.
It will be nice to cut it down a bit :scissors:
`cutAt` :speak_no_evil:

Anyway, these are my thoughts now. I'll make some of the changes later.

> While I think above gives a nice overview of these functions and potentially makes it easier to give them better names, I'd also like to propose a hopefully simpler to understand alternative set of functions. Notably omitting:
>
> * A way to move the root anchor up (`reparent`, part of `extend`). Users should declare the root anchor manually. This is what everybody is used to already and should only be necessary once per project repository.
> * An identity source (`empty`), because it's not necessary if the API is designed to take lists of sources.

`empty` shouldn't be necessary, even with `extend` instead of `union`; same for `reparent`. I probably added them for completeness, but they're a distraction.

> * `union :: Path -> ListOf SourceLike -> SourceLike`: Filters a path to only include the directories/files from the given list. It throws an error if any items have a subpath set. This is a simpler `extend`.

Wait, is this still for omission? I think we're switching to addition now.

Note to self: I do still mention `union` in some doc.

Throwing is a usability and design smell. These were intended to be combinators, so functions to operate on _any_ source input.

What is the `Path` argument for? Is it the source that provides the focus (subpath) like in my earlier iterations that had `union`?

> * `setSubpath :: Path -> SourceLike -> SourceLike`: Sets the subpath, like doing appending or removing `/path/entries` to the source path, essentially path manipulation. We just can't use `dirOf` and `+` because those don't propagate the filtering function. This is the same as the previous `focusAt`.

Correct. I'm ok with this name.

> Note that a `getSubpath` is needed too.

Already added.

> * `limitToSubpath :: SourceLike -> SourceLike`: Limits the files that get imported into the store to the the ones under the subpath set with `setSubpath`, the result has an empty `subpath`. This is like reimporting the path the source is pointing at. This is a simpler `cutAt`.

:+1:

`cutAt` was more complicated than necessary. `limitToSubpath` is a simpler, equally capable replacement.

> * Functions to get the `

Looks like you accidentally your comment :confused:

> Notably I think these are easier to separate: `union` can be introduced in one PR, `setSubpath` along with the `mkDerivation` change in another, and `limitToSubpath` in another one (though it depends on `setSubpath`)

The subpath features don't rely on `extend` either, so doing those is still a good first step, regardless of "merge" function design.
