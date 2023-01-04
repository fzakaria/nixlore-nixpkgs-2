From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Wed, 04 Jan 2023 17:30:22 +0000
Message-ID: <208227.rc1061726120@nixpkgs.nixlore.dev>
In-Reply-To: <208227.rc1059158371@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.rc1059158371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1061726120
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -829,6 +829,17 @@ rec {
> [...]
>            else mergeOneOption loc defs;
> +      getSubOptions = prefix: t2.getSubOptions prefix // t1.getSubOptions prefix;
> +      getSubModules =
> +        if t1.getSubModules == null && t2.getSubModules == null then null
> +        else if t1.getSubModules == null then t2.getSubModules
> +        # FIXME If both t1 and t2 have submodules, we should return the concatenation of both lists;
> +        # however this causes "option is already defined" errors seemingly due to `fixupOptionType`
> +        # for types of the form `either someSubmodule (listOf someSubmodule)`.

I think having the duplicate options is the right solution, because you are actually passing `someSubmodule` twice for different cases. They shouldn't be exact duplicates though, one set should be nested under `.*.` to indicate list items.
