From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Sat, 12 Aug 2023 13:56:53 +0000
Message-ID: <246939.rc1292316949@nixpkgs.nixlore.dev>
In-Reply-To: <246939.patch.d82aa84066b4@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev> <246939.patch.d82aa84066b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#discussion_r1292316949
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -35,6 +35,18 @@ merging is handled.
>  :   One element of the list *`l`*, e.g. `types.enum [ "left" "right" ]`.
>      Multiple definitions cannot be merged.
>  
> +`types.enumAttrs` *`attrs`*
> +
> +:   A type that takes one attribute name of the attrset *`attrs`* and maps it
> +    to it's value, e.g. `types.enumAttrs { "name" = "value"; ... }`.

```suggestion
:   A type that accepts the attribute names of *`attrs`*, and returns an option value
    that corresponds to the attribute value. For example in `types.enumAttrs { "name" = "value"; ... }`,
    `"name"` is a valid definition, and the option value would be `"value"`.
```
