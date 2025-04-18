From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add toIntBase function to parse hex and octal integer strings
Date: Fri, 18 Apr 2025 10:27:49 +0000
Message-ID: <187945.r2778275634@nixpkgs.nixlore.dev>
In-Reply-To: <187945@nixpkgs.nixlore.dev>
References: <187945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187945#pullrequestreview-2778275634
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

>     * Should this be a builtin and done in C++ instead?

In the past functions where preferably added to `lib` first. If performance is a concern the builtin would be added afterwards.
See `builtins.groupBy` for example: https://github.com/NixOS/nixpkgs/blob/master/lib/lists.nix#L991

>     * Where should the base max out? 16, 32?
>     * Should this replace the existing `parseJSON` implementations of `toInt` and `toIntBase10`?

Base 36 is a common and practical limit:

 -> Uses digits 0–9 and letters A–Z (or lowercase).
 
I think the naming is a bit messed up in lib.
I am in favor of having two simple functions that can be composed:

```
fromBase :: Int -> String -> Int – converts from any base to base 10.
toBase :: Int -> Int -> String – converts from base 10 to any target base.
```

These names might be less explizit than the existing `toIntBase10` names, but we don't have to put everything into the name, what should be in the documentation. See: https://wiki.haskell.org/Fairbairn_threshold. Easy to remember, read the docs once to understand how the function works is what i would prefer.

So how about making this the generic function `fromBase = from: number: ...` as in 

`fromBase 16 "FFF" -> 4095`

Your tests seem to be limited to powers of 2. How about testing other bases like `3`, `15`, `36`

>     * Is there a better way to do the alphabet thing? Maybe it should be generated with a function instead.
We have this i don't know if its worth referencing it: https://github.com/NixOS/nixpkgs/blob/master/lib/ascii-table.nix#L38C1-L43C12. Maybe just use the existing hexConverter to ensure consistency for base 16 numbers? Or make the existing converters use your implementation. (Probably not the best idea, because of performance reasons)
