From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: completely remove types.loaOf
Date: Tue, 01 Sep 2020 22:44:49 +0000
Message-ID: <96042.rc481472993@nixpkgs.nixlore.dev>
In-Reply-To: <96042.rc481465860@nixpkgs.nixlore.dev>
References: <96042@nixpkgs.nixlore.dev> <96042.rc481465860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96042#discussion_r481472993
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -326,110 +326,15 @@ rec {
> [...]
> -        merge = loc: defs: attrOnly.merge loc (convertAllLists loc defs);
> -        emptyValue = { value = {}; };
> -        getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<name?>"]);
> -        getSubModules = elemType.getSubModules;
> -        substSubModules = m: loaOf (elemType.substSubModules m);
> -        functor = (defaultFunctor name) // { wrapped = elemType; };
> -      };
> +    # drop this in the future:

Done, I also applied the changes to `list`, which shared a similar fate.
