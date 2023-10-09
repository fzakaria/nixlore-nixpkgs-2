From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.attrsToList: add function
Date: Mon, 09 Oct 2023 22:33:25 +0000
Message-ID: <254452.rc1350894578@nixpkgs.nixlore.dev>
In-Reply-To: <254452.patch.d70633f91cb2@nixpkgs.nixlore.dev>
References: <254452@nixpkgs.nixlore.dev> <254452.patch.d70633f91cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254452#discussion_r1350894578
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -542,6 +542,25 @@ rec {
> [...]
> +     Example:
> +       attrsToList {foo=1; bar="asdf";}
> +       => [ { name = "bar"; value = "asdf"; } { name = "foo"; value = 1; } ]
> +
> +     Type:
> +       attrsToList :: AttrSet -> [ { name:: String; value :: Any; }]
> +
> +  */

```suggestion
  /*
    Deconstruct an attrset to a list of name-value pairs as expected by [`builtins.listToAttrs`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-listToAttrs).
    Each element of the resulting list is an attribute set with these attributes:
    - `name` (string): The name of the attribute
    - `value` (any): The value of the attribute
    
    The following is always true:
    ```nix
    builtins.listToAttrs (attrsToList attrs) == attrs
    ```
    
    :::{.warning}
    The opposite is not always true however:
    ```nix
    attrsToList (builtins.listToAttrs list) != list
    ```
    
    This is because the `listToAttrs` removes duplicate names and doesn't preserve the order of the list.
    :::

    Example:
      attrsToList { foo = 1; bar = "asdf"; }
      => [ { name = "bar"; value = "asdf"; } { name = "foo"; value = 1; } ]

    Type:
      attrsToList :: AttrSet -> [ { name :: String; value :: Any; }]

  */
```
