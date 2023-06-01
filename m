From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Thu, 01 Jun 2023 11:05:47 +0000
Message-ID: <235267.rc1212986842@nixpkgs.nixlore.dev>
In-Reply-To: <235267.patch.9790e70150c8@nixpkgs.nixlore.dev>
References: <235267@nixpkgs.nixlore.dev> <235267.patch.9790e70150c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267#discussion_r1212986842
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -198,8 +198,20 @@ rec {
> [...]
> +        if index >= len then
> +          default
> +        else if pred value then
> +          value
> +        else
> +          recurse (index + 1);
> +    in
> +    recurse 0;

This will overflow the evaluator stack when the match is sufficiently far into the list.
I think you could do it in O(log n) frames by structuring the control flow as a tree instead of a stack.
The first idea I had for this traversal is something like this:

```
let recurseUp = offset: iterationSize:
       binarySearch in [offset, offset+iterationSize)
       if found then found
       else if out of bounds then throw  # actually binarySearch would throw
       else recurseUp (offset+iterationSize) (iterationSize * 2)
in recurseUp 0 1
```

However, you could implement only a regular binary search, with the downside that the best case isn't as good.

Actually I think Nix should implement a trampoline builtin so we can write tail recursive stuff with some effort. (Or "just" proper tail recursion)

```
# pseudocode
trampoline = v:
  while not v?value
    v = v.thunk
  return v.value
```

... but we don't have that, so the current change is a regression and we'd have to wait a long time or do the binary search thing.
Oh and that trampoline thing is actually a lot like a lazy list if you were to keep the old `v`, but we don't need to get into that. I think?
