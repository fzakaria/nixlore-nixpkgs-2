From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Throw better function-in-list error
Date: Mon, 15 Aug 2022 10:54:25 +0000
Message-ID: <185827.rc945614725@nixpkgs.nixlore.dev>
In-Reply-To: <185827.patch.a817632680a0@nixpkgs.nixlore.dev>
References: <185827@nixpkgs.nixlore.dev> <185827.patch.a817632680a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185827#discussion_r945614725
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -782,11 +783,22 @@ rec {
> [...]
>          else let allInvalid = filter (def: ! type.check def.value) defsFinal;
> -        in throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
> +        in if parentTypeName == "listOf" && type.name != "functionTo" && any (def: isFunction def.value) defsFinal
> +        then throw ''
> +          A list element definition for option `${showOption (init loc)}' is not of type `${type.description}', but a function. Definition values:${showDefs allInvalid}
> +          Did you mean to apply the function to the next element instead? Add parenthesis to do so, e.g. like this:
> +              ${showOption (init loc)} = [
> +                (neovim.override { vimAlias = true; })

This will be confusing when there's an actual `neovim` in the user configuration.

An abstract example may be better, and it may also be helpful to give a "before and after" for those who can't conceive of such a weird list syntax to exist.
```
Wrong:
  [ foo.override { bar = true; } ]
Correct:
  [ (foo.override { bar = true; }) ]
```
Mixing user input and examples will also raise the less-than-useful questions: why does it suggest to change the value for <option> something entirely different? Am I supposed to change my config to use a path-style attribute definition; I though those were equivalent?
So I think it's better to keep it simple and only report an example as part of the explanation and let the user infer how it applies to their config.

Nitpick: the plural of parenthesis is parentheses.
