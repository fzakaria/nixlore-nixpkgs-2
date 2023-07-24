From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `lib.trivial.orElse`, and tests for `lib.trivial.mapNullable`
Date: Mon, 24 Jul 2023 23:01:31 +0000
Message-ID: <244222.c1648736294@nixpkgs.nixlore.dev>
In-Reply-To: <244222@nixpkgs.nixlore.dev>
References: <244222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244222#issuecomment-1648736294
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> lib.pipe null [
>   (mapNullable (x: x + 1))
>   (orElse 1)
> ];
> ```
> 
> Please write for the reader. The following leaves zero questions as to what it means, and it's an order of magnitude faster.
> ```nix
> x: if x == null then 1 else x + 1
> ```

After taking another look, I have to agree with @roberth here. The second code sample is a bunch more efficient because it doesn't have to do any function calls, whereas the first one calls 3 functions, Nix notably doesn't do any inlining to make this faster, each function call does have a cost. You could use `NIX_SHOW_STATS=1` for some measurements.

And it's also easier to read, instead of having to understand what `pipe`, `mapNullable` and `orElse` do, one just needs to understand `if` statements. Arguably `if` statements are a bit harder to write and format though (NixOS/rfcs#101 should improve that).

I can imagine it making code that already uses `lib.pipe` easier though. It would be good to have a bunch of real-world code use `orElse` so we could see if it's really necessary.
