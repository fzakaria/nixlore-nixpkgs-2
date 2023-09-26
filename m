From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Tue, 26 Sep 2023 18:28:12 +0000
Message-ID: <256544.rc1337624104@nixpkgs.nixlore.dev>
In-Reply-To: <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1337624104
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -86,15 +86,63 @@ rec {
> [...]
> +
> +    A call like
> +
> +    ```nix
> +    foldl' op acc₀ [ x₀ x₁ x₂ ... xₙ₋₁ xₙ ]
> +    ```
> +
> +    is (denotationally) equivalent to

```suggestion
    is (denotationally) equivalent to the following, but with the added benefit that `foldl'` itself will never overflow the stack.
```
