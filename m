From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 18:57:41 +0000
Message-ID: <205190.rc1046252699@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1044320032@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1044320032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046252699
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +- :heavy_plus_sign: In shells, just running `foo` as a command wouldn't execute the file `foo`, whereas `./foo` would execute the file. In contrast, `foo/bar` does execute that file without the need for `./`. This can lead to confusion about when a `./` needs to be prefixed. If a `./` is always included, this becomes a non-issue. This effectively then means that paths don't overlap with command names.
> +- :heavy_plus_sign: Prepending with `./` makes the relative paths always valid as Nix path expressions
> +- :heavy_plus_sign: Using paths in command line arguments could give problems if not escaped properly, e.g. if a path was `--version`. This is not a problem with `./--version`. This effectively then means that paths don't overlap with GNU-style command line options
> +- :heavy_minus_sign: `./` is not required to resolve relative paths, resolution always has an implicit `./` in front
> +- :heavy_minus_sign: It's more pretty without the `./`, good for error messages and co.
> +  - :heavy_plus_sign: But similarly, it could be confusing whether something was even a path
> +    e.g. `foo` could be anything, but `./foo` is more clearly a path
> +- :heavy_plus_sign: Makes it more uniform with absolute paths (those always start with `/`)

Not the case since we don't need to handle absolute path normalisation at all now
