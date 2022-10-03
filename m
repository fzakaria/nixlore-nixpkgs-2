From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 09:37:43 +0000
Message-ID: <122608.rc985572923@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985572923
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/pipe.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/pipe.py
> @@ -0,0 +1,80 @@
> [...]
> +def pipe(pipeline, data):
> +    debug("pipeline", pipeline)
> +    partial_funcs = list(tlz.map(preapply_func, pipeline))
> +    debug('partial_funcs', partial_funcs)
> +    return tlz.pipe(
> +        data,
> +        *partial_funcs
> +    )

I know it's pretty, but just to be able to use this syntax we have to implement these combinators, depend on `toolz`, and wrap our functions with `@curry`. I think they are not pulling their weight for a small script like this.

I bet if we were to write our code like below, this PR would actually be shorter:

```
foo = f(foo, a, b)
foo = g(foo, c)
```
