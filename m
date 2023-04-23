From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/generators: add toLua/mkLuaInline
Date: Sun, 23 Apr 2023 16:55:49 +0000
Message-ID: <225496.rc1174612310@nixpkgs.nixlore.dev>
In-Reply-To: <225496.rc1174570802@nixpkgs.nixlore.dev>
References: <225496@nixpkgs.nixlore.dev> <225496.rc1174570802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225496#discussion_r1174612310
X-GitHub-Login: ony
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

Having that type signature will not help for discovery this generator like in case of primitive functions. No other generators have it. And documentation for [`toINI` in noogle](https://noogle.dev/?selected=%22lib.generators.toINI%22&term=%22toINI%22)  skewed.  
So it also requires changing how block comment formatted as those `*` at beginning interpreted as list item.

Are there any documentation and/or discussion about format?  
Are there any tools that helps to render those comments to test locally?

P.S. It would be great if doctest-like thing will be in Nix.
