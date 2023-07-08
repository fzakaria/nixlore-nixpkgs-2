From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fix: Improve doc
Date: Sat, 08 Jul 2023 20:17:53 +0000
Message-ID: <242318.rc1257348791@nixpkgs.nixlore.dev>
In-Reply-To: <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
References: <242318@nixpkgs.nixlore.dev> <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242318#discussion_r1257348791
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -1,26 +1,66 @@
> [...]
> +      foobar = self.foo + self.bar;
> +    }; in self
> +    { bar = "bar"; foo = "foo"; foobar = "foobar"; }
>      ```
>  
> -    Nix evaluates this recursion until all references to `self` have been
> -    resolved. At that point, the final result is returned and `f x = x` holds:
> +    `let` bindings are nice, but as it is with `let` bindings in general, we may get more reuse out of the code by defining a function.

This is a very handwavy motivation. It does not explain at all why we would go down that path.
