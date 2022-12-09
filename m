From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 20:43:26 +0000
Message-ID: <205190.rc1044829357@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1043854242@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1043854242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044829357
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,152 @@
> [...]
> +- :heavy_plus_sign: `.` can be interpreted as a shell command (it's a builtin for sourcing files in bash and zsh)
> +- :heavy_plus_sign: `.` would be the only path without a `/` and therefore not a valid Nix path in expressions
> +- :heavy_minus_sign: `./.` is rather long
> +  - :heavy_minus_sign: We don't require users to type this though, it's mainly just used as a library output.
> +    As inputs all three variants are supported for relative paths (and we can't do anything about absolute paths)
> +- :heavy_minus_sign: `builtins.dirOf "foo" == "."`, so `.` would be consistent with that
> +- :heavy_plus_sign: `./.` is consistent with the [decision to have leading `./`](#leading-dots)
> +

I'm gonna change the `any` to `every`
