From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Throw better function-in-list error
Date: Tue, 09 Aug 2022 20:05:05 +0000
Message-ID: <185827.rc941753498@nixpkgs.nixlore.dev>
In-Reply-To: <185827.rc941752973@nixpkgs.nixlore.dev>
References: <185827@nixpkgs.nixlore.dev> <185827.rc941752973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185827#discussion_r941753498
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -782,11 +783,22 @@ rec {
> [...]
> +
> +    # internal, unstable interface, only used locally
> +    _mergedValueWithContext = parentTypeName:
>        if isDefined then
>          if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
>          else let allInvalid = filter (def: ! type.check def.value) defsFinal;
> -        in throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
> +        in if parentTypeName == "listOf" && type.name != "functionTo" && any (def: isFunction def.value) defsFinal

`any (def: isFunction def.value) defsFinal`

I suppose you'd only have to check `allInvalid`?
