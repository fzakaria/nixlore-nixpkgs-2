From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Sat, 18 Mar 2023 14:59:13 +0000
Message-ID: <221361.c1474872293@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#issuecomment-1474872293
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `builtins.filterPath` on any argument (works the same on normal paths and lazy paths), uses the relative path to the filter root:

All source filtering primops have been wrapped so far, and the focus of that branch is on the fetchers, not necessarily on source filtering. I wouldn't count too much an that function being a deeply thought out design.

> (and doesn't allow you to filter out `/`, I think that's another bug in lazy trees):

Checking `/` makes it more lawful. The filter is consulted for every path, regardless of where the new root lies.

Suppose you have a filter f that rejects `./doc`, it'd be strange for the same filter to accept `./doc` if the root of the source was restricted to `./doc`. Should files suddenly appear, despite using the same filter function?

```nix
let
  build = f: dir: doIt {
    doc = filter f (dir + "/doc");
    src = filter f (dir + "/src");
  };

in
{
  pkg = build (path: type: true) ./pkg;
  pkgWithoutDoc = build (path: type: path != ./doc) ./pkg;
}
```


> * Moving the `.nix` file around that does the source filtering requires updating all the absolute path expressions within it. Subpath strings wouldn't have to be updated.

Conversely, if you change the root of the source, perhaps because you need to include something from a parent directory, you have to update the subpath strings.

> * You practically can't use path values for filtering non-local repository sources, e.g. something from NIX_PATH, or if we wanted the same interface to filter fetched sources.

This is unnecessary IFD anyway. Good riddance.

> 3\. It's easy to accidentally import paths into the store _while_ you're trying to filter them out, e.g. `path: type: hasSuffix ".nix" path` would import `path` into the store!

`hasSuffix` shouldn't do that.
