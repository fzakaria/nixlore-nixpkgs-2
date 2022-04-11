From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Mon, 11 Apr 2022 08:34:29 +0000
Message-ID: <168175.c1094709597@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#issuecomment-1094709597
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if the compiled regex can be reused

Nix caches compiled regexes in a lookup table.
Like all(?) primops, it does not do anything before it's fully applied, meaning that we can't take advantage of currying, but that seems like an insignificant loss.

> searching for a 5 letter infix which was not present within a 10,000 character string.

Is this a common use case?
I would expect it to be used on many short strings instead. This might lead to a somewhat different result.
