From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 19:24:47 +0000
Message-ID: <205190.rc1046287499@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1044379554@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1044379554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046287499
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +- :heavy_minus_sign: Unexpected result when normalising intermediate paths, like `normalise ("foo" + "/") + "bar" == "foobar"`
> +  - :heavy_plus_sign: Does this have a real use case?
> +  - :heavy_plus_sign: Don't use `+` to append paths, this library has a `join` function for that
> +    - :heavy_minus_sign: Users might use `+` out of habit though
> +- :heavy_plus_sign: The `realpath` command also removes trailing slashes
> +- :heavy_plus_sign: Even with a trailing slash, the path is the same, it's only an indication that it's a directory
> +- :heavy_plus_sign: Normalisation should return the same string when we know it's the same path, so removing the slash.
> +  This way we can use the result as an attribute key.

I removed this in a commit now, but the idea was that e.g.

```nix
{
  environment.etc."some/file.conf".source = foo;
}
```

and

```nix
{
  environment.etc."some/file.conf/".source = bar;
}
```

should trigger an eval-time error because the same path is assigned twice.
