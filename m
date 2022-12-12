From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 22:55:39 +0000
Message-ID: <205190.rc1046472762@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046406750@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046406750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046472762
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +  - (Idempotency) Normalising multiple times gives the same result:
> +
> +        subpath.normalise (subpath.normalise p) == subpath.normalise p
> +
> +  - (Uniqueness) There's only a single normalisation for a path:
> +
> +        subpath.normalise p != subpath.normalise q => $(realpath -ms ${p}) != $(realpath -ms ${q})

Yeah this is pseudo-syntax, it should just be easy to read, I don't mind using `->`.

I feel like it would be too verbose to link to the manpage of `realpath` here. Curious people could easily find it online by just making a web search for "realpath" though. Same for why `-ms` and not `--canonicalize-missing --no-symlinks`. Though frankly I think we can just remove those flags, they aren't necessary for this law.

Yeah `realpath` is treated as the program that will resolve the path in the end, not the actual implementation. This gives us the freedom to use any input values supported by `realpath`, as long as it doesn't change the output.
