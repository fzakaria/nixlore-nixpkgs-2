From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 10:45:57 +0000
Message-ID: <205190.rc1044322519@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044322519
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +Arguments
> +
> +- :heavy_plus_sign: `./` would be inconsistent with [the decision to not have trailing slashes](#trailing-slashes)
> +- :heavy_minus_sign: `.` is how `realpath` normalises paths
> +- :heavy_plus_sign: `.` can be interpreted as a shell command (it's a builtin for sourcing files in bash and zsh)
> +- :heavy_plus_sign: `.` would be the only path without a `/` and therefore not a valid Nix path in expressions
> +- :heavy_minus_sign: `./.` is rather long
> +  - :heavy_minus_sign: We don't require users to type this though, it's mainly just used as a library output.

```suggestion
  - :heavy_minus_sign: We don't require users to type this though, as it's only output by the library.
```
