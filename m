From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Tue, 26 Sep 2023 18:26:07 +0000
Message-ID: <256544.rc1337621828@nixpkgs.nixlore.dev>
In-Reply-To: <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1337621828
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -86,15 +86,63 @@ rec {
> [...]
> +    starting with an initial accumulator.
>  
> -     The difference is that evaluation is forced upon access. Usually used
> -     with small whole results (in contrast with lazily-generated list or large
> -     lists where only a part is consumed.)
> +    Before each application of the operator, the accumulator value is evaluated.
> +    This behavior makes this function stricter than [`foldl`](#function-library-lib.lists.foldl).
> +    Compared to regular recursive functions, this allows avoiding stack overflows on large lists.

```suggestion
```

This sentence doesn't belong in this paragraph, because the paragraph is about strictness, not the stack behavior. Specifically _this_ seemed to refer to the preceding sentence, which would be an incorrect relation.

Alternatively, you could move this sentence after "Before each application of the operator, the accumulator value is evaluated.", in which case it does hold up.

However, the relation between strictness and stack overflows is mostly an implementation detail, so I'd be happy to present these aspects in separate paragraphs.
