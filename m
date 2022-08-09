From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Throw better function-in-list error
Date: Tue, 09 Aug 2022 19:52:49 +0000
Message-ID: <185827.rc941744206@nixpkgs.nixlore.dev>
In-Reply-To: <185827.patch.a817632680a0@nixpkgs.nixlore.dev>
References: <185827@nixpkgs.nixlore.dev> <185827.patch.a817632680a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185827#discussion_r941744206
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -782,11 +783,22 @@ rec {
> [...]
> +        then throw ''
> +          A list element definition for option `${showOption (init loc)}' is not of type `${type.description}', but a function. Definition values:${showDefs allInvalid}
> +          Did you mean to apply the function to the next element instead? Add parenthesis to do so, e.g. like this:
> +              ${showOption (init loc)} = [
> +                (neovim.override { vimAlias = true; })
> +              ]''
> +        else
> +          throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"

The `then` logic is not specific to the merging process, but rather to the list type. A higher order function would better separate the concerns.
```suggestion
        in f <<args>>;"
```
A lot seems to come from the lexical scope actually, so if there aren't any relevant args, it's not actually higher order, which is great. In this case `f` is just a parameter that does the error throwing part.
