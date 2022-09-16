From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 16 Sep 2022 08:19:42 +0000
Message-ID: <177272.rc972749290@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r972749290
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -200,7 +200,7 @@ There are several ways to tweak how Nix handles a package for which there are wa
>      }
>      ```
>  
> -    Note that `ignoreWarningsPackages` is only checked if `ignoreWarningsPredicate` is not specified.
> +    Note that `ignoreWarningsPackages` is only checked if `ignoreWarningsPredicate` is not specified. You can manually integrate the expression `builtins.elem (lib.getName pkg) ignoreWarningsPackages` into the predicate to still make use of the package list in addition to the custom predicates.

Always be explicit and provide full examples. We can make it easier for readers to make use of our instructions.

````suggestion
    Note that `ignoreWarningsPackages` is only used if `ignoreWarningsPredicate` is not specified.
    
    You can manually inspect the list `ignoreWarningsPackages` to combine it with custom predicates, as in the following example:
    
    ```nix
    {
      ignoreWarningsPredicate = pkg: 
        builtins.elem (lib.getName pkg) ignoreWarningsPackages
        ||
        lib.all (issue: issue.kind == "deprecated") (pkg.meta.issues or [])
    }
    ```
````

This is probably a weird way of formatting it. Feel free to come up with something that fits to extending the previous example and is still readable.
