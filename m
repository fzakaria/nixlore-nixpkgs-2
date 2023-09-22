From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Fri, 22 Sep 2023 10:46:48 +0000
Message-ID: <256544.rc1334215310@nixpkgs.nixlore.dev>
In-Reply-To: <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1334215310
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -86,15 +86,67 @@ rec {
> [...]
> +    # Or ignoring builtins.seq
> +    op (op (... (op (op (op acc₀ x₀) x₁) x₂) ...) xₙ₋₁) xₙ
> +    ```
> +
> +    The only difference is that the second version would always cause a stack overflow for large enough lists,
> +    which isn't a problem with this function.
> +
> +    Type: foldl' :: (acc -> el -> acc) -> acc -> [el] -> acc

It'd be better to pick one of `el` or `x`.
It's technically not a problem to have `x_n :: el`, but I think for the mind it's better to have one name for the value and the type, like we do with `acc`.
