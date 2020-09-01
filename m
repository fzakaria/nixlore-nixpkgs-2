From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: completely remove types.loaOf
Date: Tue, 01 Sep 2020 22:24:35 +0000
Message-ID: <96042.rc481465860@nixpkgs.nixlore.dev>
In-Reply-To: <96042.patch.20d491a317d9@nixpkgs.nixlore.dev>
References: <96042@nixpkgs.nixlore.dev> <96042.patch.20d491a317d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96042#discussion_r481465860
X-GitHub-Login: cole-h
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

I think this line should stand out more (sorry for another suggestion). Maybe just add a `FIXME:` or `TODO:` prefix, so it's easier to notice that something still needs doing here?
