From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `lib.trivial.orElse`, and tests for `lib.trivial.mapNullable`
Date: Wed, 26 Jul 2023 11:02:12 +0000
Message-ID: <244222.c1651558880@nixpkgs.nixlore.dev>
In-Reply-To: <244222@nixpkgs.nixlore.dev>
References: <244222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244222#issuecomment-1651558880
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> calls 3 functions

Make that 10 calls.
 - `lib.pipe`
 - `lib.pipe null`
 - `mapNullable`
 - `x: x + 1`
 - `orElse`
 - `foldl'` (curried primops are a bit more efficient than curried lambdas, so I'll count this once)
 - `reverseApply` 2×
 - `reverseApply x` 2×

... almost all of which allocate closures (`Env`s), and there's the unavoidable list allocation as well.
