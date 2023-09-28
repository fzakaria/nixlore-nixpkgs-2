From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: lib.trivial.withAttrRemainder: Ergonomic pattern matching on attribute sets
Date: Thu, 28 Sep 2023 11:45:09 +0000
Message-ID: <257763.c1738987234@nixpkgs.nixlore.dev>
In-Reply-To: <257763@nixpkgs.nixlore.dev>
References: <257763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257763#issuecomment-1738987234
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr this is in support of an antipattern, and please optimize code for casual readers instead

> the proliferation of `{ a, ... }@args` followed by `builtins.removeAttrs args ["a"]`.

While it certainly doesn't look great, this is actually an antipattern in the data model, and not a superficial "syntax" problem.

Ideally your data model (which includes the attrsets matched by lambdas) consists of either "records" or "dicts". See [Nix about JSON](https://nixos.org/manual/nix/stable/contributing/cli-guideline#returning-future-proof-json) for an analogous description in a JSON context.

In addition to the dynamics described on that page, I might add that a combined dict + record does not allow the attribute names of the record to be checked for typos because they'd be assumed to be valid dict items instead.

> handy

Adding a function like this legitimizes the pattern, whereas we should actively try to avoid it, especially in new code.

I can imagine using a function like this in existing code that needs to be adapted to a new case it wasn't originally designed for. In such a case I'd rather see explicitly what's going on rather than hiding the problem behind `args._more`, which is arguably rather magical and would not at all be obvious to a casual reader.
