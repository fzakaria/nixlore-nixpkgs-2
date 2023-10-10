From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.attrsToList: add function
Date: Tue, 10 Oct 2023 09:46:39 +0000
Message-ID: <254452.rc1352043330@nixpkgs.nixlore.dev>
In-Reply-To: <254452.patch.d70633f91cb2@nixpkgs.nixlore.dev>
References: <254452@nixpkgs.nixlore.dev> <254452.patch.d70633f91cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254452#discussion_r1352043330
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -542,6 +542,36 @@ rec {
> [...]
> +    builtins.listToAttrs (attrsToList attrs) == attrs
> +    ```
> +
> +    :::{.warning}
> +    The opposite is not always true however:
> +    ```nix
> +    attrsToList (builtins.listToAttrs list) != list
> +    ```

This reads almost like a double negation because of the `:`.

```suggestion
    The opposite is not always true however. In general:
    ```nix
    attrsToList (builtins.listToAttrs list) != list
    ```
```
