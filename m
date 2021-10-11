From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: add attrsRec type
Date: Mon, 11 Oct 2021 20:17:24 +0000
Message-ID: <141274.rc726543903@nixpkgs.nixlore.dev>
In-Reply-To: <141274.rc726508995@nixpkgs.nixlore.dev>
References: <141274@nixpkgs.nixlore.dev> <141274.rc726508995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141274#discussion_r726543903
X-GitHub-Login: infinisil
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

This seems to solve the problem of merge order, but it keeps another problem from `attrs` that values aren't checked, which includes things like `mkIf`, etc. not working. E.g.:
```
nix-repl> :p types.attrs.merge [] [ { value.a = "test"; } { value.a = mkForce 20; } ]     
{ a = { _type = "override"; content = 20; priority = 50; }; }

nix-repl> :p types.attrsRec.merge [] [ { value.a = "test"; } { value.a = mkForce 20; } ]        
{ a = «error: assertion ((isAttrs  lhs) && (isAttrs  rhs)) failed at /home/infinisil/src/nixpkgs/lib/types.nix:352:77»; }
```

This is handled correctly by e.g. `attrsOf anything`:
```
nix-repl> :p (types.attrsOf types.anything).merge [] [ { value.a = "test"; } { value.a = mkForce 20; } ]
{ a = 20; }
```

Or even just `anything` directly:
```
nix-repl> :p types.anything.merge [] [ { value.a = "test"; } { value.a = mkForce 20; } ]                 
{ a = 20; }
```
