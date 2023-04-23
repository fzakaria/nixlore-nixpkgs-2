From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/generators: add toLua/mkLuaInline
Date: Sun, 23 Apr 2023 17:39:28 +0000
Message-ID: <225496.rc1174617871@nixpkgs.nixlore.dev>
In-Reply-To: <225496.rc1174570160@nixpkgs.nixlore.dev>
References: <225496@nixpkgs.nixlore.dev> <225496.rc1174570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225496#discussion_r1174617871
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -426,4 +426,59 @@ ${expr "" v}
> [...]
> +   *>     }
> +   *>   }
> +   *> }
> +   */
> +  toLua = { indent ? "" }@args: v:
> +    with builtins;
> +    let
> +      indent' = "${indent}  ";

Replaced use of ticks (`'`) with explicit names like `innerIndent` and `innerArgs`. Also fully incorporated part of `toPretty` related to indentation.
