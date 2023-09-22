From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Fri, 22 Sep 2023 08:44:49 +0000
Message-ID: <256544.rc1334084546@nixpkgs.nixlore.dev>
In-Reply-To: <256544.patch.dd72ff27f783@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.patch.dd72ff27f783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1334084546
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -505,6 +505,38 @@ runTests {
>        };
>      };
>  
> +  testFoldl'Empty = {
> +    expr = foldl' (acc: el: abort "operation not called") 0 [ ];

```suggestion
    expr = foldl' (abort "function must not be used") 0 [ ];
```
