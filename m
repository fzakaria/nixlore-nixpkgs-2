From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `lib.trivial.orElse`, and tests for `lib.trivial.mapNullable`
Date: Mon, 24 Jul 2023 22:20:06 +0000
Message-ID: <244222.c1648703375@nixpkgs.nixlore.dev>
In-Reply-To: <244222@nixpkgs.nixlore.dev>
References: <244222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244222#issuecomment-1648703375
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following leaves zero questions as to what it means

I agree with this, but only for a first time reader. After having read the definition (or just understood) the function once, it's IMO easier to both read and use afterwards. And I would make the argument that this is the case for large parts of lib as well. We could just unwrap a bunch of abstraction to make it easier for first time readers, but this sounds like a bad idea in the long run.

Personally, I feel like this is both common enough and the expansion is bothersome enough to read in the middle of something nontrivial that it is worth abstracting, but I know we disagree about that.

> and it's an order of magnitude faster

I don't get what you mean here. Faster to write, faster to understand, faster to execute?

> No! It's not the values that get mapped when we say map! It's the function on items that is mapped to a function on lists, etc.

I'm not a 100% stable on the formal mathematics behind this so I can't really comment. But do you know of another word to use when talking about mapping values rather than functions? Something like applying, transforming or imaging?

For both correctness and readability, maybe we could use something "less mathematical" like `replaceNullWith`?

> My counterproposal is to remove mapNullable. That way we don't need to test it either.

What do you think @infinisil?
