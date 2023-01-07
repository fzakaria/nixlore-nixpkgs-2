From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Sat, 07 Jan 2023 12:19:22 +0000
Message-ID: <208227.rc1063997735@nixpkgs.nixlore.dev>
In-Reply-To: <208227.rc1059158371@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.rc1059158371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1063997735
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

This PR actually makes things worse because some modules [in the wild](https://github.com/nix-community/home-manager/blob/9e565f0d9d41c19a94f55af205c328ec5177fc0a/modules/programs/firefox.nix#L282) are doing `either (addCheck (submodule a) looksLikeA) (submodule b)` to work around that problem, and since we now map submodules under `either` we destroy the added check.

Since this should be behind a feature flag those modules will have time to migrate, but the question is *to what*? Should we add `extraChecks` (or `requiredKeys`?) as an argument to `submoduleWith`? Should we just make `mkOptionType` overridable?

Should we define `mapSubModules` so that it preserves `checks`, so that no migration is needed for this?
