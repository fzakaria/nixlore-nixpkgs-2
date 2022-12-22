From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docs/fix attrsets
Date: Thu, 22 Dec 2022 17:10:09 +0000
Message-ID: <207227.rc1055673131@nixpkgs.nixlore.dev>
In-Reply-To: <207227.patch.5ff21bfc73f5@nixpkgs.nixlore.dev>
References: <207227@nixpkgs.nixlore.dev> <207227.patch.5ff21bfc73f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207227#discussion_r1055673131
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -168,8 +168,7 @@ rec {
>         ] { a.b.c = 0; }
>         => { a = { b = { d = 1; }; }; x = { y = "xy"; }; }
>  
> -    Type:
> -      updateManyAttrsByPath :: [AttrSet] -> AttrSet -> AttrSet
> +    Type: updateManyAttrsByPath :: [{ path :: [string], update :: (a -> b) }] -> AttrSet -> AttrSet

```suggestion
    Type: updateManyAttrsByPath :: [{ path :: [string], update :: (Any -> Any) }] -> AttrSet -> AttrSet
```

I'd think `Any` should be used here since it's the convention. Same for all the other types you wrote using type variables.
