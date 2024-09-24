From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: use lib.systems.equals for crossSystem
Date: Tue, 24 Sep 2024 09:36:41 +0000
Message-ID: <254763.c2370775675@nixpkgs.nixlore.dev>
In-Reply-To: <254763@nixpkgs.nixlore.dev>
References: <254763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254763#issuecomment-2370775675
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the problem solved here was that this code relied on a rather unpredictable equality check, making the invocation of Nixpkgs very delicate when it comes to the exact _identity_ (or value address if you will) of the values that are passed in for local and cross. This is basically never a thing in a language that's _mostly_ referentially transparent under its own `==` operator.
More concretely, users implicitly and reasonably expect that the following produce the same package set:
- `nixpkgs { cross = elaborate "a"; local = elaborate "a"; }`
- `let a = elaborate "a"; in nixpkgs { cross = a; local = a; }`.

I'm sorry that this change broke your workflow, but I think this is still the right behavior, and we should solve the problem you describe explicitly.

I agree that unifying the native and cross code paths should be a goal (with the possible exception of splicing being slower than no splicing), so until we have achieved that it should definitely be possible to experiment with that code path.
You could work around it by making the platform object subtly different, but perhaps a better way is to add a Nixpkgs `config` option that enables the "native cross" code path instead of the "non-cross" code path.
Would that solve the problem for you?
