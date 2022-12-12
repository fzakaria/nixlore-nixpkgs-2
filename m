From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 19:08:20 +0000
Message-ID: <205190.rc1046267097@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1044343749@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1044343749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046267097
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +Arguments
> +
> +- :heavy_plus_sign: It requires resolving symlinks to have proper behavior, since e.g. `foo/..` would not be the same as `.` if `foo` is a symlink.
> +  - :heavy_plus_sign: We can't resolve symlinks without filesystem access
> +  - :heavy_plus_sign: Nix also doesn't support reading symlinks at eval-time
> +  - :heavy_minus_sign: What is "proper behavior"? Why can't we just not handle these cases?
> +    - :heavy_plus_sign: E.g. `equals "foo" "foo/bar/.."` should those paths be equal?
> +      - :heavy_minus_sign: That can just return `false`, the paths are different, we don't need to check whether the paths point to the same thing

I'm gonna write "We could just not handle such cases, e.g. " instead, otherwise it's not clear why this `equals` example is brought up
