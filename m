From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/attrsets: add cartesianProductOfSets function
Date: Mon, 25 Jan 2021 20:32:30 +0000
Message-ID: <110787.rc564023803@nixpkgs.nixlore.dev>
In-Reply-To: <110787.patch.123045a57056@nixpkgs.nixlore.dev>
References: <110787@nixpkgs.nixlore.dev> <110787.patch.123045a57056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110787#discussion_r564023803
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -494,4 +494,26 @@ rec {
> [...]
> +      in builtins.map f attrValues;
> +    crossApply = attrName: attrValues: list:
> +      builtins.concatMap (set: crossMap set attrName attrValues) list;
> +    crossSet = set: let
> +        names = builtins.attrNames set;
> +        f = (list: name: crossApply name (set."${name}") list);
> +      in builtins.foldl' f [{}] names;
> +  in crossSet;

I feel like the `let in` are a bit distracting, how about
```nix
{
  cartesianProductOfSets = attrsOfLists:
    lib.foldl' (listOfAttrs: attrName:
      concatMap (attrs:
        map (listValue: attrs // { ${attrName} = listValue; }) attrsOfLists.${attrName}
      ) listOfAttrs
    ) [{}] (attrNames attrsOfLists);
}
```

Instead
