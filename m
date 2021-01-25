From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/attrsets: add cartesianProductOfSets function
Date: Mon, 25 Jan 2021 20:50:04 +0000
Message-ID: <110787.rc564033802@nixpkgs.nixlore.dev>
In-Reply-To: <110787.rc564023803@nixpkgs.nixlore.dev>
References: <110787@nixpkgs.nixlore.dev> <110787.rc564023803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110787#discussion_r564033802
X-GitHub-Login: tfc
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

you're right, looks much cleaner. i incorporated your suggestion.
