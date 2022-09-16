From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 16 Sep 2022 10:17:18 +0000
Message-ID: <177272.rc972872990@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc972749290@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc972749290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r972872990
X-GitHub-Login: piegamesde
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

I agree it's not ideal. Before applying your suggestion though, I'll try to come up with a solution where users don't have to deal with such thing in the first place.
