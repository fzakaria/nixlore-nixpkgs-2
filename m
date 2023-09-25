From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Mon, 25 Sep 2023 20:55:28 +0000
Message-ID: <256544.rc1336380299@nixpkgs.nixlore.dev>
In-Reply-To: <256544.rc1334211262@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.rc1334211262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1336380299
X-GitHub-Login: infinisil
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

I now removed any text after the code. It's really not that important to point out the difference, nobody would ever write that code anyways.

And the think about stack overflows is already mentioned in an earlier paragraph, so I don't think it needs to be repeated. I did reword that slightly though. ([diff](https://github.com/NixOS/nixpkgs/compare/aef47192193e7bc8a05b7c25aee711f504c42434..a9c39cd680c090ee9415e7ffd83191d7bab43b27))
