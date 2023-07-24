From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Mon, 24 Jul 2023 20:30:19 +0000
Message-ID: <239722.c1648559905@nixpkgs.nixlore.dev>
In-Reply-To: <239722@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1648559905
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't merge functions that have no use case. If `allUnique` exists, it satisfies @Stunkymonkey's use case, and we don't know of any other use cases, so `allUniqueBy` would just not get used at all.

So I don't think we should have `allUniqueBy` here now. We can still introduce it later in case somebody asks for it with a use case.

I also want to point out that https://github.com/NixOS/nixpkgs/pull/119286 also tried to introduce a `fastUnique :: (a -> a -> bool) -> [a] -> [a]`, though it didn't get a lot of feedback. Notably that PR's only use case for `fastUnique` also just used `lessThan` for the comparison.

--- 

I do however think that we need a better name. Currently we only have
- `lib.lists.unique :: [ a ] -> [ a ]`: slow but works on items that aren't comparable

The `allUnique` from this PR is:
- `lib.lists.allUnique :: [ a ] -> bool`: fast but doesn't work on items that aren't comparable

This would then lead to an inconsistent library where `allUnique` is different from `unique` and then checking if the result is the same.

So instead we should probably have functions like these:
- `lib.lists.unique :: [ a ] -> [ a ]`: slow but works on items that aren't comparable
- `lib.lists.allUnique :: [ a ] -> bool`: slow but works on items that aren't comparable
- `lib.lists.fastUnique :: [ a ] -> [ a ]`: fast but doesn't work on items that aren't comparable
- `lib.lists.fastAllUnique :: [ a ] -> bool`: fast but doesn't work on items that aren't comparable

We could also deprecate `unique` and go for something like:
- `lib.lists.slowUnique :: [ a ] -> [ a ]`: slow but works on items that aren't comparable
- `lib.lists.slowAllUnique :: [ a ] -> bool`: slow but works on items that aren't comparable
- `lib.lists.fastUnique :: [ a ] -> [ a ]`: fast but doesn't work on items that aren't comparable
- `lib.lists.fastAllUnique :: [ a ] -> bool`: fast but doesn't work on items that aren't comparable

And then you could also think of how the `By` variants fit nicely into this schema
