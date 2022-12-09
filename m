From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 10:42:07 +0000
Message-ID: <205190.rc1044319382@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044319382
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +- :heavy_minus_sign: It's more pretty without the `./`, good for error messages and co.
> +  - :heavy_plus_sign: But similarly, it could be confusing whether something was even a path
> +    e.g. `foo` could be anything, but `./foo` is more clearly a path
> +- :heavy_plus_sign: Makes it more uniform with absolute paths (those always start with `/`)
> +  - :heavy_minus_sign: Not relevant though, this perhaps only simplifies the implementation a tiny bit
> +- :heavy_plus_sign: `find` also outputs results with `./`
> +  - :heavy_minus_sign: But only if you give it an argument of `.`. If you give it the argument `some-directory`, it won't prefix that
> +- :heavy_minus_sign: `realpath --relative-to` doesn't output `./`'s

```suggestion
- :heavy_minus_sign: `realpath --relative-to` doesn't prefix relative paths with `./`
```
