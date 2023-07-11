From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Report a good error when option tree has bare type
Date: Tue, 11 Jul 2023 11:01:59 +0000
Message-ID: <242339.rc1259573749@nixpkgs.nixlore.dev>
In-Reply-To: <242339.rc1258599252@nixpkgs.nixlore.dev>
References: <242339@nixpkgs.nixlore.dev> <242339.rc1258599252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242339#discussion_r1259573749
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

Let's fix that first:
 - #242812
