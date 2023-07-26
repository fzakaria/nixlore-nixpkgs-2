From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Wed, 26 Jul 2023 19:27:38 +0000
Message-ID: <239722.c1652367106@nixpkgs.nixlore.dev>
In-Reply-To: <239722@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1652367106
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's called `sort`, I'd expect a sorted list to be returned.

A version of `unique` that first sorts items and then makes them unique, will return a sorted result.

> allUnique seems like a good name

As mentioned earlier, we already have `lib.unique` that only uses `==` (and is therefore slower). It would be odd for these two functions to behave differently. In particular the implementation of `allUnique` should be equivalent to
```nix
allUnique = list:
  list == unique list
```

Which wouldn't be the case.
