From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 17 Sep 2022 20:40:21 +0000
Message-ID: <191171.rc973626454@nixpkgs.nixlore.dev>
In-Reply-To: <191171.patch.0ada9fff8a86@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.patch.0ada9fff8a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r973626454
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -113,8 +113,20 @@ rec {
> [...]
> -    , # Function applied to each definition that should return true if
> +    , # ☠ DO NOT USE WITHOUT KNOWING WHAT YOU ARE DOING ☠
> +      # Function applied to each definition that should return true if
>        # its type-correct, false otherwise.
> +      # However, for composite types (lists, attrsets, submodules), this only checks
> +      # the top level (i.e. is this a list) without recursing into the elements.
> +      # This is done because the inner elements are checked differently by the module
> +      # system, at the cost of making this function useless as a pure type check.

```suggestion
      # Function applied to each definition that must return false when a definition
      # does not match the type. It should not check more than the root of the value,
      # because evaluating contained reduces laziness, leading to unnecessary
      # infinite recursions in the module system.
      # Further checks of contained values should be performed by throwing in
      # the merge function.
      # Strict and deep type checking can be performed by calling lib.deepSeq on
      # the merged value.
```
