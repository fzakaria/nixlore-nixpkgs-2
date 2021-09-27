From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Mon, 27 Sep 2021 22:07:45 +0000
Message-ID: <136909.c928343651@nixpkgs.nixlore.dev>
In-Reply-To: <136909@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#issuecomment-928343651
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's discuss the end goal:

From the module author's perspective, defaults and examples can be in three distinct formats:

1. an arbitrary Nix value to be pretty-printed to a string and rendered as Nix code
2. a string representing a Nix expression to be rendered as Nix code
3. a string representing a literal snippet of documentation to be included verbatim in the manual

(currently 2 and 3 are treated as the same, this is the problem you're raising)

Since Nix doesn't have sum types, we're left with basically two ways to encode this:

- "in-band", wrapping values in `_type`d attrsets (possibly defaulting to type 1 for values without a `_type`)
- "out-of-band", having three separate option attributes, e.g. `default`, `defaultExpr`, `defaultDoc` and similarly for `example` (names are obviously debatable)

(currently I think we're doing a mix of the two: out-of-band for `default` because we need to separate the value from its representation, and in-band for `example` with `literalExample`)

I think this is the first choice we have to make, and I would be in favour of the "out-of-band" way, but this is probably way out of scope for this PR.

In any case, I think using `literalExample` for defaults is confusing and currently doesn't help distinguish 2 and 3, so it should be dropped.
