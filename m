From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fix: Improve doc
Date: Sat, 08 Jul 2023 20:16:52 +0000
Message-ID: <242318.rc1257348637@nixpkgs.nixlore.dev>
In-Reply-To: <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
References: <242318@nixpkgs.nixlore.dev> <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242318#discussion_r1257348637
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -1,26 +1,66 @@
> [...]
> +    looks a lot like our earlier `let` binding, and that's no coincidence.
> +    Fix is no more than such a recursive `let` binding, but with everything
> +    except the recursion factored out into a function parameter `f`.
> +
> +    ```nix
> +    fix = f:
> +      let self = f self; in self;
> +    ```

What helped me understand this is an eval trace where we apply x to f and see how self is replaced by x, yielding the let expression in the previous sample.
