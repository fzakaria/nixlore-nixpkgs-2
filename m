From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Wed, 31 May 2023 19:21:08 +0000
Message-ID: <222981.rc1212201507@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1210210507@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1210210507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1212201507
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,206 @@
> [...]
> +```nix
> +./non-existent
> +```
> +```
> +error: lib.fileset.trace: Expected second argument "/home/user/my/project/non-existent" to be a path that exists, but it doesn't.
> +```
> +
> +File sets can be composed using the functions [`union`](#function-library-lib.fileset.union) (and the list-based equivalent [`unions`](#function-library-lib.fileset.unions)), [`intersect`](#function-library-lib.fileset.intersect) (and the list-based equivalent [`intersects`](#function-library-lib.fileset.intersects)) and [`difference`](#function-library-lib.fileset.difference), the most useful of which are [`unions`](#function-library-lib.fileset.unions) and [`difference`](#function-library-lib.fileset.difference):

I imagined that two-argument functions would still be preferred for use cases like "I have a file set, intersect that with only files in ./lib", which would be e.g.
```nix
intersect ./lib (fileFilter (file: file.ext == "nix") ./.)
```

But I'm just realizing that the list-based one isn't much worse:
```nix
intersects [ ./lib (fileFilter (file: file.ext == "nix") ./.) ]
```

Though it does require adding a `]` at the end, which isn't the case for the two-argument function.
