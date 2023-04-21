From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: __toString attrs considered strings
Date: Fri, 21 Apr 2023 16:48:37 +0000
Message-ID: <136063.c1518091872@nixpkgs.nixlore.dev>
In-Reply-To: <136063@nixpkgs.nixlore.dev>
References: <136063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136063#issuecomment-1518091872
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `isCoercibleToString` [now split up as `isConvertibleWithToString` and `isStringLike`](https://github.com/NixOS/nixpkgs/pull/208168), the difference between builtin strings and stringlikes becomes a bit more clear. However, I'd still argue that `lib.isString` may be a more appropriate name for `isStringLike`:

- if `lib.isFunction` acknowledges functionlikes, why not have `lib.isString` allow stringlikes? `builtins.isString` exists for when the distinction matters
  (this is mostly just for design consistency)
- otherwise, one might argue overloading the meaning of `isString` is the wrong approach - which implies `lib.isFunction` should be `isFunctionLike`, but we may just not want to consider that change for backcompat/precedence reasons

If this is too drastic of a change, what if we only changed option `types.str` (and related string types) to use `check = isStringLike`? This is one of the biggest users of `builtins.isString` that would benefit from allowing stringlikes.

One potential pitfall to consider here is that coercion and `toString` behave differently for paths (which `isStringLike`):  so a path in place of a str/string might lead to surprising behaviour - the path would resolve to a store path unless one explicitly uses `toString`. This is already how one has to treat paths when using `"${./abc}"` though, so maybe that makes it less surprising. Though it could be argued that `x ? __toString || x ? outPath` is actually a more "pure" stringlike type, because it behaves in a way that is (more) indistinguishable from a builtin string.
(as stated previously in the PR, `toString x == "${x}"` only applies to attrset stringlikes, and not paths)

<hr/>

cc @roberth @ncfavier for opinions
