From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Report a good error when option tree has bare type
Date: Mon, 10 Jul 2023 19:33:08 +0000
Message-ID: <242339.rc1258788371@nixpkgs.nixlore.dev>
In-Reply-To: <242339.rc1258599252@nixpkgs.nixlore.dev>
References: <242339@nixpkgs.nixlore.dev> <242339.rc1258599252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242339#discussion_r1258788371
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -615,7 +615,13 @@ let
>            loc = prefix ++ [name];
>            defns = defnsByName.${name} or [];
>            defns' = defnsByName'.${name} or [];
> -          optionDecls = filter (m: isOption m.options) decls;
> +          optionDecls = filter
> +            (m: m.options?_type
> +                && (m.options._type == "option"
> +                    || throwDeclarationTypeError loc m.options._type

`byName` is also used for definitions, not just declarations, oddly enough. It's an example of DRY gone wrong.
If anything, we should get rid of it - inline it.
Why would that place make it less complex?
