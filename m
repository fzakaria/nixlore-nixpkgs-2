From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/generators: add toLua/mkLuaInline
Date: Sun, 23 Apr 2023 15:39:46 +0000
Message-ID: <225496.rc1174602183@nixpkgs.nixlore.dev>
In-Reply-To: <225496.rc1174570160@nixpkgs.nixlore.dev>
References: <225496@nixpkgs.nixlore.dev> <225496.rc1174570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225496#discussion_r1174602183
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

Later in code both `indent` (one passed in) and `indent'` (next level) are used. It is possible to replace all usages of `"${indent'}Something"` with `"${indent}  Something"`. But benefit of having it here allow to have only one place where we change indent. Of course we can use something like `"${indent}${indentInc}Something"`, but I find it way to much words there.  
Inner calls to `toLua` is done with `{ indent = indent'; }` to get inner values indented one level deeper.

I think I peeked into https://github.com/NixOS/nixpkgs/blob/4ec4c6fda90cec38b0878bf6e601f5df82ae5a8f/lib/generators.nix#L299-L300

I can change name(s) if main concern is use of tick (`'`) to indicate next level.
