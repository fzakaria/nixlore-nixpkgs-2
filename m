From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Tue, 04 Jul 2023 06:53:07 +0000
Message-ID: <239722.c1619619851@nixpkgs.nixlore.dev>
In-Reply-To: <239722@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1619619851
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having `allUniqueBy` and sort by the predicate seems a bit odd for me. Can you explain to me what you want to achieve with this?

genericism.

> Why do you want to sort differently and then check if there is equality in subsequent elements?

not sure we understand the question, but "list contains duplicates" and "two adjacent equal elements in sort order exist" are the same thing.

> If we would filter the list and only look for uniqueness in a subset of the list this makes sense to me. But sorting based on a predicate and then check if the previous is equal does not really make sense to me.

if you filter anything at all you can no longer check uniqueness though? filtering a list literally means dropping things from it, invalidating the entire idea of checking the original for any kind of uniqueness?

> fyi: my main motivation is to have the function `allUnique`.

and we don't want to stop that function existing. but limiting it to things that are directly `<`-comparable is short-sighted and *will* trip people up when used on eg `listOf (enum [ 1 2 "open" ])`
