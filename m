From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Tue, 14 Mar 2023 22:02:08 +0000
Message-ID: <221204.rc1136265944@nixpkgs.nixlore.dev>
In-Reply-To: <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev> <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#discussion_r1136265944
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -205,7 +205,12 @@ rec {
> [...]
>    */
> -  normalizePath = s: (builtins.foldl' (x: y: if y == "/" && hasSuffix "/" x then x else x+y) "" (stringToCharacters s));
> +  normalizePath = s:
> +    if isPath s then throw ''
> +      lib.strings.normalizePath: The argument (${toString s}) is not a string but a path, which is not supported.
> +          Values of the path data type are always normalised in Nix, there's no need to do that manually.
> +          To normalise subpaths when working with path data types, please use `lib.path.subpath.normalise`.''
> +    else builtins.foldl' (x: y: if y == "/" && hasSuffix "/" x then x else x+y) "" (stringToCharacters s);

```suggestion
    else
      builtins.foldl'
        (x: y: if y == "/" && hasSuffix "/" x then x else x+y)
        ""
        (stringToCharacters s);
```

Now we can read it, yay!
