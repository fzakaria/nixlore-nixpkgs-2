From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Fri, 22 Sep 2023 10:42:43 +0000
Message-ID: <256544.rc1334211262@nixpkgs.nixlore.dev>
In-Reply-To: <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1334211262
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -86,15 +86,67 @@ rec {
> [...]
> +    accₙ₊₁
> +
> +    # Or ignoring builtins.seq
> +    op (op (... (op (op (op acc₀ x₀) x₁) x₂) ...) xₙ₋₁) xₙ
> +    ```
> +
> +    The only difference is that the second version would always cause a stack overflow for large enough lists,
> +    which isn't a problem with this function.

Stack overflows aren't part of the Nix language semantics, so I'd phrase this a bit differently.
Also I would refrain from comparing these two models, precisely because they're different kinds of models. They are not to be treated as example code.
Furthermore, even if you did, the example with the `let`s and `seq`s will still overflow the stack.

```suggestion
    The most significant benefit of `foldl'` over any hand-written recursion is that it gives the Nix evaluator the opportunity to avoid a stack overflow, even if regular calls are susceptible to this error condition.
```
