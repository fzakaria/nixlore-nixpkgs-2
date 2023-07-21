From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `lib.trivial.orElse`, and tests for `lib.trivial.mapNullable`
Date: Fri, 21 Jul 2023 09:42:57 +0000
Message-ID: <244222.c1645307535@nixpkgs.nixlore.dev>
In-Reply-To: <244222@nixpkgs.nixlore.dev>
References: <244222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244222#issuecomment-1645307535
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> lib.pipe null [
>   (mapNullable (x: x + 1))
>   (orElse 1)
> ];
> ```

Please write for the reader. The following leaves zero questions as to what it means, and it's an order of magnitude faster.

```nix
x: if x == null then 1 else x + 1
```

> `mapNullable`

`Nullable` is not a lawful functor, so I wouldn't call that map. `Nullable t` is very distinct from `Maybe t`/`Option[T]`, being backed by a union type rather than a sum type. Concretely this means that `Just Nothing` is not representable, so information is lost, assumptions are broken and you shouldn't use it to program anything non-trivial.

So for trivial programs, you're better off writing out the if-then-else.
And for non-trivial programs, you should also avoid it because you don't want your readers to make assumptions about how "map" functions behave.

My counterproposal is to remove `mapNullable`. That way we don't need to test it either.

> `mapNullTo`

No! It's not the values that get mapped when we say `map`! It's the _function on items_ that is mapped to a _function on lists_, etc.
