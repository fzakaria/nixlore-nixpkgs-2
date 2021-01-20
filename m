From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: Preserve versions
Date: Wed, 20 Jan 2021 13:38:44 +0000
Message-ID: <109815.c763611232@nixpkgs.nixlore.dev>
In-Reply-To: <109815@nixpkgs.nixlore.dev>
References: <109815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109815#issuecomment-763611232
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason why you did not choose the simple solution for providing these aliases?

@peti By refactoring it, I figured we can address:

> However, a "safety" mechanism must be introduced in nixpkgs in order to ensure that the alias stays in sync.

from the issue.

Without refactoring it, we don't have the data to compute the latest ghc minor version.

The package sets can also be generated from the list, by adding attributes for the compiler config and optional package set config.

I like that it simplifies the integer-simple / native-bignum logic and that it removes the risk of a change accidentally causing an infinitely big tree of `recurseIntoAttrs` sets.
When the package sets are refactored, the boilerplate will be reduced, reducing copy paste errors.

Furthermore, this approach opens the door to migrate the naming convention with little effort. Doing so could prevent a problem like what go [encountered](https://github.com/golang/go/issues/23553).

So yes, it will not be a simple solution to the issue I referenced, but I do believe that it simplifies the code and makes it more robust and useful. (when done)

Do you think these are a valid changes?
