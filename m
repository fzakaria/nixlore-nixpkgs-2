From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 21 Oct 2023 15:53:16 +0000
Message-ID: <122608.rc1367750854@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc985572923@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc985572923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1367750854
X-GitHub-Login: adrian-gierakowski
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

>  to use this syntax we have to implement these combinators

Which combinators are you referring to?

Also not sure what you are objecting to: the proposed `dsl` for expressing graph\layer processing pipelines as nix values, or how it is implemented in python?

I agree this is not "idiomatic" python, but maybe implementing functional dsl's is not what it was designed for in the first place. Maybe I should have chose a different language, but I invested quite a bit of energy implementing the `slip_paths` algo using `python-igraph` in the first place, and didn't want to throw it all away  (the idea of the dsl came later)

given the task at hand I believe the use of toolz is most appropriate 

sure, outside the dsl implementation we could avoid using toolz, but since it's already part of the project I couldn't stop myself from using it as every time I see code like:

```python
list = []

for x in xs:
  list.appent(x)
```

I die a little :)

Also, I am not a python dev so idiomatic python doesn't come naturally 

If you'd like to refactor the code a bit to make it more idiomatic I would be happy to accept a PR (you could submit it to my fork).
