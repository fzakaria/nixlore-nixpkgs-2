From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: add attrsRec type
Date: Mon, 11 Oct 2021 19:05:17 +0000
Message-ID: <141274.rc726508995@nixpkgs.nixlore.dev>
In-Reply-To: <141274.patch.6e3f350bf032@nixpkgs.nixlore.dev>
References: <141274@nixpkgs.nixlore.dev> <141274.patch.6e3f350bf032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141274#discussion_r726508995
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -344,6 +345,14 @@ rec {
>        emptyValue = { value = {}; };
>      };
>  
> +    attrsRec = mkOptionType {
> +      name = "attrs";
> +      description = "attribute set (merged recursively)";
> +      check = isAttrs;
> +      merge = loc: foldl' (res: def: recursiveUpdate res def.value) {};

Maybe something like this can avoid depending on merge order?
```suggestion
      merge = loc: foldl' (res: def: recursiveUpdateUntil (_: lhs: rhs: assert isAttrs lhs && isAttrs rhs; false) res def.value) {};
```
