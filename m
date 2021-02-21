From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Sun, 21 Feb 2021 12:15:32 +0000
Message-ID: <112083.c782848434@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#issuecomment-782848434
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

considerations about the short names
I have an idea that may improve the feel of this interface. The new functions have a new style of interface that is a bit distinct from `cleanSourceWith`.

`cleanSourceWith`:
  - has `Source` in the name
  - params are an attribute set, doing many things at once. Too many?
  - users can't find the `rename` function because it's a `name` parameter in `cleanSourceWith`
  - looks unappealing when mixed with the other combinators like `unionSource` or `reparentSource`
```nix
cleanSourceWith { name = "myproject-src"; src = unionSource ./pom.xml (cleanSource ./src); }
```
`sources.filter` (idea):
 - uses `source` attrset for namespacing
 - params are minimalistic: just the filter function and original source. If you need something else, use a different function
 - matches the "style" of `sources.union`
 - can't pluralize for lists like `unionSource` -> `unionSources`. `sources.unionAll`?
 - can be used with `inherit` or `with`
```nix
with sources;
rename "myproject-src" (union ./pom.xml (clean ./src))
```
```nix
with souces;
rename "myproject-src" (
  union
    ./pom.xml
    (filter (path: _type: /* ... */) ./src)
)
```
