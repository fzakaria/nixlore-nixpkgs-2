From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: Optimize pipe, showWarnings and toHexString
Date: Mon, 06 Sep 2021 17:40:06 +0000
Message-ID: <135840.c913787662@nixpkgs.nixlore.dev>
In-Reply-To: <135840@nixpkgs.nixlore.dev>
References: <135840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135840#issuecomment-913787662
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs/NixOS make very few calls, <~100, so I don't think so. If you have a relevant use case, it can be discussed.

That's is an egg and chicken problem.
Few calls because it is unconvenient to use.

> We can already concatenate and format in Nix. We can not reuse libc `sprintf`, because those aren't rigorously standardized, killing any hopes for reproducibility, we don't have a good way to pass variadic arguments anyway and the name is awful: it does not print nor does it sprint. It also does not follow the camelCase naming convention we usually maintain for builtins.

Of course `libc`s sprintf is not a option.
`builtins.sprintf` supposes to be a 1-ary function returning a function whose arity is the count of `%` in its argument.
A naive demo is something like
```nix
  sprintf = fmt:
     if fmt == "%s" then id
     else if fmt == "%d" then toString
     else if fmt == "%x" then toHexString
     else if fmt == "%X" then a: toUpper (toHexString a)
     else if fmt == "Hello %xth %s!" then (a: b: "Hello ${toHexString a}th ${toString b}")
     else ..
```that's why it is too tricky (but possible) to implement something like this in pure Nix to cover comprex formatting, but trivial as C++ builtins
