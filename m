From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.stringLike: init
Date: Fri, 22 Sep 2023 10:57:38 +0000
Message-ID: <256353.c1731221862@nixpkgs.nixlore.dev>
In-Reply-To: <256353@nixpkgs.nixlore.dev>
References: <256353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256353#issuecomment-1731221862
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess more concretely, `lib.strings.isStringLike` would also accept path values, which when treated as a string get imported into the store, which is far from obvious from the type name. This is in comparison to e.g. `types.pathInStore`, which perhaps unexpectedly doesn't allow arbitrary path values.

Imo we have too many pathy types with unclear semantics already:
- `types.path`: Accepts anything string-coercible, including path values, but doesn't determine whether path values get imported or not
- `types.pathInStore`: Accepts anything string-coercible that when coerced is under the Nix store. Counter-intuitively doesn't accept arbitrary paths even though they'd turn into a store path if coerced to a string. Does accept Nix store path literals.
- `types.package`: Accepts derivations and anything string-coercible that when coerced _is_ a Nix store path. As with `types.pathInStore`, doesn't accept arbitrary paths, even though the `merge` function deceptively has logic to handle paths. The return value always _looks_ like a derivation, though is actually just a fake derivation if a non-derivation was passed.
- `types.shellPackage`: Almost like `package`, but only accepts derivations (and they need the `shellPath` attribute).
- `types.str`: Only accepts string values

This is just a mess, and `stringLike` would just add to that.

Instead we should work towards a more clear set of types that have clearer semantics, including how path values get handled, what the intended use case is, ensuring the return value is always the same type, with the same semantics no matter the input type.
