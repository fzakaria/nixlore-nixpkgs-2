From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Tue, 17 Oct 2023 22:38:16 +0000
Message-ID: <239722.rc1362890949@nixpkgs.nixlore.dev>
In-Reply-To: <239722.patch.66261e996125@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.patch.66261e996125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1362890949
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -687,6 +687,47 @@ rec {
> [...]
> +       => false
> +       allUnique [ 3 2 4 1 ]
> +       => true
> +   */
> +  allUnique = lst: (builtins.length (unique lst) == builtins.length lst);
> +
> +  /* Check unique elements by sorting the list with a comparator and checking uniqueness with the previous element.
> +     O(n) complexity on top of `sort`.

```suggestion
  /* Sort a list using the `<` operator and remove any duplicate elements.
     O(n log n) complexity.
```
I think it's better to document the overall complexity.
