From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Report a good error when option tree has bare type
Date: Mon, 14 Aug 2023 08:59:19 +0000
Message-ID: <242339.rc1293190707@nixpkgs.nixlore.dev>
In-Reply-To: <242339.rc1258599252@nixpkgs.nixlore.dev>
References: <242339@nixpkgs.nixlore.dev> <242339.rc1258599252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242339#discussion_r1293190707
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

The refactoring has highlighted that these are two different errors: one for `options` (here) and one for `config` which you've referenced above.

I believe this resolves the question whether there's anything left to DRY.
