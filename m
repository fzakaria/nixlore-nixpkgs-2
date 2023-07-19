From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{findFirstIndex,commonPrefix}`: init
Date: Wed, 19 Jul 2023 15:16:31 +0000
Message-ID: <243520.rc1268229093@nixpkgs.nixlore.dev>
In-Reply-To: <243520.patch.7f61b01600ec@nixpkgs.nixlore.dev>
References: <243520@nixpkgs.nixlore.dev> <243520.patch.7f61b01600ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243520#discussion_r1268229093
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -180,18 +180,18 @@ rec {
> [...]
>        else head found;
>  
> -  /* Find the first element in the list matching the specified
> +  /* Find the first index in the list matching the specified
>       predicate or return `default` if no such element exists.
>  
> -     Type: findFirst :: (a -> bool) -> a -> [a] -> a
> +     Type: findFirstIndex :: (a -> bool) -> Any -> [a] -> (Int | Any)

```suggestion
     Type: findFirstIndex :: (a -> Bool) -> b -> [a] -> (Int | b)
```

- a more useful type
- internally consistent capitalization

Also differentiating from module system types is good because those check definitions, not plain values.
