From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Mon, 06 Nov 2023 19:22:42 +0000
Message-ID: <239722.rc1383855721@nixpkgs.nixlore.dev>
In-Reply-To: <239722.patch.66261e996125@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.patch.66261e996125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1383855721
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -821,6 +821,47 @@ rec {
> [...]
> +
> +     Example:
> +       allUnique [ 3 2 3 4 ]
> +       => false
> +       allUnique [ 3 2 4 1 ]
> +       => true
> +   */
> +  allUnique = list: (builtins.length (unique list) == builtins.length list);

```suggestion
  allUnique = list: (length (unique list) == length list);
```

In `lib` the preference is to import all symbols at the top (minor performance boost). `length` is already available so no need to import it.

Also make sure this is the case for the other functions.
