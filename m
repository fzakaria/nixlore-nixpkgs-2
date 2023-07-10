From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Report a good error when option tree has bare type
Date: Mon, 10 Jul 2023 16:57:33 +0000
Message-ID: <242339.rc1258599252@nixpkgs.nixlore.dev>
In-Reply-To: <242339.patch.0d472a620123@nixpkgs.nixlore.dev>
References: <242339@nixpkgs.nixlore.dev> <242339.patch.0d472a620123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242339#discussion_r1258599252
X-GitHub-Login: infinisil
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

I'm a bit worried about the code complexity. Could this maybe be implemented here instead? https://github.com/NixOS/nixpkgs/blob/d45e075d11b02f7dee591a8d2599ba79e6b15674/lib/modules.nix#L566-L579

That code would've thrown the error beforehand
