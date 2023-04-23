From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/generators: add toLua/mkLuaInline
Date: Sun, 23 Apr 2023 12:19:52 +0000
Message-ID: <225496.rc1174570802@nixpkgs.nixlore.dev>
In-Reply-To: <225496.patch.e9b416168a8d@nixpkgs.nixlore.dev>
References: <225496@nixpkgs.nixlore.dev> <225496.patch.e9b416168a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225496#discussion_r1174570802
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -426,4 +426,59 @@ ${expr "" v}
>        abort "generators.toDhall: cannot convert a null to Dhall"
>      else
>        builtins.toJSON v;
> +
> +  /*
> +   * Translate a simple Nix expression to Lua representation with occasional
> +   * Lua-inlines that can be construted by mkLuaInline function.
> +   *

in lib/attrsets.nix you can see how some functions are documented. I like those but also I guess that's what is used by https://noogle.dev/ to deduce the type so adding a `Type: AttrSet -> Any -> String` could be interesting.
