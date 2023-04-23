From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/generators: add toLua/mkLuaInline
Date: Sun, 23 Apr 2023 14:21:09 +0000
Message-ID: <225496.rc1174590244@nixpkgs.nixlore.dev>
In-Reply-To: <225496.rc1174570160@nixpkgs.nixlore.dev>
References: <225496@nixpkgs.nixlore.dev> <225496.rc1174570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225496#discussion_r1174590244
X-GitHub-Login: ambroisie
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

Unless I am mistaken, the initial `indent` is necessary for correctly indenting lists/attrsets.
