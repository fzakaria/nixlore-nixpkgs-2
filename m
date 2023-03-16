From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Thu, 16 Mar 2023 01:08:18 +0000
Message-ID: <221361.c1471120593@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#issuecomment-1471120593
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main consideration here is that `builtins.path`'s `filter` (and everything else with the same interface like `lib.cleanSourceWith`) is fundamentally problematic because it's called with string values containing absolute paths:

I'm not arguing for absolute paths strings. I'm arguing for path values.

Nonetheless, functions that work with either representation can be made compatible, as long as they operate on a shared representation that is complete enough. That's not to say that we shouldn't design primarily for path values though. Path values are the most useful representation, so if any compromises would need to be made, let's make them in favor of path values.


> `builtins.path`

This should be replaced by a new primop, e.g. `builtins.filterTree` which is at least a `(Path -> String -> Bool) -> Path -> Path`.
Doesn't Eelco's proof of concept change `path` to behave like that?
In Nixpkgs, we can emulate this behavior for current and older Nix.


> `cleanSourceWith`

This can stick around for compatibility, but I agree that it is not good.


> by using subpath strings for filtering instead, establishing a cleaner foundation to base source filtering on.

"Let's use a low level interface and implement it ourselves" feels like a safe choice because you have "full control" or you can "implement it exactly the way you like", but to buy into that, you need to ignore that path values are already a very good abstraction, and path values already exist and users must interact with them regardless of the choices we make in this library.
By using a path type that doesn't match the path literals' type, your creating a worse user experience.


> The main reason for this is really the lazy trees mess, which is entirely abstracted away with this.

I will keep reminding Eelco that breaking path semantics is not ok, and we can all make sure that lazy trees keeps offering the primitives we need for the filtering library.
We can't let unnecessary sandbagging creep into the library design. It creates unnecessary "requirements" that are really just extrinsic complexity. The Nix team is not going to let that broken `toString` thing get merged, or the other breaking changes for that matter. Also I don't think we need `toString` anyway, because we have `baseNameOf` and `dirOf`.
If lazy trees blocks anything, I'm 99.5% confident that it's something that must be fixed in either lazy trees or in the source filtering library.




> But also note that I don't think this interface needs to be directly exposed to the user in most cases (maybe all?),

It is though. If it exists, people are going to use it, and it when we have three styles of interface, people will hate all of them, because they don't know what to expect where. Many users won't touch source filters for months on end, so don't count on anyone memorizing a map of the source filtering landscape. It should be simple and consistent.

> instead a source combinators API (supporting path expressions) should be useful enough to (almost?) never have to write a custom filter function or subpaths.

That is the goal, but I wouldn't predicate the design of the library on users using it in the ideal manner, if at all possible.




> ```nix
> filter (path: type: path != ./src/README.md) ./src
> ```
> 
> This doesn't actually work btw, you'd need toString 

Works just fine when `path` is a path value, as the name suggests. No `toString` required.
