From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.asserts.assertAll: init
Date: Tue, 07 Feb 2023 18:02:38 +0000
Message-ID: <215166.rc1099021050@nixpkgs.nixlore.dev>
In-Reply-To: <215166.patch.e5a794b77d98@nixpkgs.nixlore.dev>
References: <215166@nixpkgs.nixlore.dev> <215166.patch.e5a794b77d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215166#discussion_r1099021050
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -50,4 +57,36 @@ rec {
> [...]
>  
> +  /*
> +  Assert that a condition holds for all elements of a list. If it doesn't,
> +  the first element violating the condition and its index will be given to
> +  construct an error message.
> +
> +  Type:
> +    assertAll :: (a -> Bool) -> [a] -> (Int -> a -> String) -> Bool

Design decisions:
1. Should it be called with named arguments instead? E.g.
    ```nix
    # assertAll :: {
    #   condition :: a -> Bool;
    #   list :: [a];
    #   message :: Int -> a -> String;
    # } -> Bool
    assert assertAll {
      condition = n: n != 2;
      list = [ 1 3 5 ];
      message = i: n: "Index ${toString i}, value ${toString n} failed.";
    };
    ```
    [RFC 135](https://github.com/NixOS/rfcs/pull/135) also goes in that direction

2. Should the message have access to not only the first, but _all_ elements that don't satisfy the condition? The module system has such a use case: https://github.com/NixOS/nixpkgs/blob/12053de9e5279dcf9d444a99871db7a2615c27d8/lib/modules.nix#L765-L767
  How should this look like? Maybe
    ```nix
    # assertAll :: {
    #   condition :: a -> Bool;
    #   list :: [a];
    #   message :: [{ index :: Int; value :: a; }] -> String;
    # } -> Bool
    assert assertAll {
      condition = n: n != 2;
      list = [ 1 2 3 ];
      message = failingElements: "Index ${(head failingElements).index}, value ${(head failingElements).value} failed.";
    ```
