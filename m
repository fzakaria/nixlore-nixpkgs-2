From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Fri, 22 Sep 2023 10:30:59 +0000
Message-ID: <256544.rc1334199769@nixpkgs.nixlore.dev>
In-Reply-To: <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1334199769
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -86,15 +86,67 @@ rec {
> [...]
> +
> +    A call like
> +
> +    ```nix
> +    foldl' op acc₀ [ x₀ x₁ x₂ ... xₙ₋₁ xₙ ]
> +    ```
> +
> +    is semantically the same as

```suggestion
    is denotationally equivalent to
```

If we're going to talk about the semantics, we have to pick the right semantics.

We should then also (later) discuss the other semantics, the operational semantics:

```diff
+However, operationally, the accₙ bindings are optimized away using a single memory location instead.
```
