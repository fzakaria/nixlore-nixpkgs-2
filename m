From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Wed, 12 Oct 2022 16:10:31 +0000
Message-ID: <112083.c1276422096@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#issuecomment-1276422096
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * `union :: Path -> ListOf SourceLike -> SourceLike`: Filters a path to only include the directories/files from the given list. It throws an error if any items have a subpath set. This is a simpler `extend`.
> 
> Wait, is this still for omission? I think we're switching to addition now.

I was thinking of removing `extend` and replacing it with `union` here, because ignoring the subpath of `a`, any `extend a bs` can be replaced with `union commonPrefixPath ([ a ] ++ bs)` (with the user manually figuring out `commonPrefixPath`).

> Throwing is a usability and design smell. These were intended to be combinators, so functions to operate on _any_ source input.

As far as I can see, `extend` currently just ignores any subpaths on its list argument, it only takes the subpath from the first argument right? My proposed `union` just changes that to a `throw` when the list argument has any subpaths, because ignoring them would leave people wondering.

If somebody needs a subpath of the result, they can do `setSubpath ./some/path (union ./. [ ... ])`.

> What is the `Path` argument for? Is it the source that provides the focus (subpath) like in my earlier iterations that had `union`?

The path argument of `union` is the root of the store import. It's notably only a path, not a source filter, so no `subpath` or filtering, it only provides the root anchor.

> > * Functions to get the `
> 
> Looks like you accidentally your comment confused

Ah whoops, was gonna say "Functions to get the `subpath`, `origSrc`, etc.", probably a good idea to have that
