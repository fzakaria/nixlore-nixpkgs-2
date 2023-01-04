From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Wed, 04 Jan 2023 10:19:20 +0000
Message-ID: <208227.rc1061331796@nixpkgs.nixlore.dev>
In-Reply-To: <208227.rc1059158371@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.rc1059158371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1061331796
X-GitHub-Login: ncfavier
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

> Perhaps `listOf` could convert the returned options with a `"${prefix}*."` prefix.

That would result in duplicated options, which isn't great.

> Another possibility is to turn `t: either submodule t` into a specialized type constructor to make this behavior explicit. (Not a big fan of that?)

I don't like that either :|
