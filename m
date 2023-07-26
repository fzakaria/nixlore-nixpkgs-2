From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Wed, 26 Jul 2023 10:48:08 +0000
Message-ID: <239722.c1651537983@nixpkgs.nixlore.dev>
In-Reply-To: <239722@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1651537983
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All a user needs to know is which comparison method is used, and that implementations that are restricted to `==` are significantly slower; e.g. O(n²).
For this reason the `<` should be the implicit default in the naming scheme; for example:

  - `sortBy : (a -> b) -> [a] -> [a]` where `b` supports `<`
  - `sortByEq : (a -> b) -> [a] -> [a]` where `b` supports `==`

However, these functions seem to be comparisons. `allUnique` seems like a good name, because of the `all` function. `Unique` is a good signal for functions that don't really sort, except perhaps as an implementation detail. If it's called `sort`, I'd expect a sorted list to be returned.

  - `allUnique`
  - `allUniqueEq` (perhaps not even necessary at this point)
