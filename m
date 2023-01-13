From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.path.append: init
Date: Fri, 13 Jan 2023 17:19:09 +0000
Message-ID: <208887.rc1069727865@nixpkgs.nixlore.dev>
In-Reply-To: <208887.rc1069187723@nixpkgs.nixlore.dev>
References: <208887@nixpkgs.nixlore.dev> <208887.rc1069187723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208887#discussion_r1069727865
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -94,6 +95,47 @@ let
> [...]
> +      append /foo "./bar//baz/./"
> +      => /foo/bar/baz
> +
> +      # can append to root directory
> +      append /. "foo/bar"
> +      => /foo/bar
> +
> +      # first argument needs to be a Nix path value

This might be especially confusing because the next line errors for `append "/foo" "bar"`, where the first argument does indeed look like a "path". Maybe it should be

```suggestion
      # first argument needs to be a path data type
```

instead
