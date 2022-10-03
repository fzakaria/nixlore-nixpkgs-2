From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 08:43:52 +0000
Message-ID: <122608.rc985523384@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985523384
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/flatten_references_graph.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/flatten_references_graph.py
> @@ -0,0 +1,45 @@
> [...]
> +            # remove empty layers
> +            lambda xs: len(xs) > 0,
> +            tlz.map(
> +                lambda g: g.vs["name"],
> +                list_of_graphs
> +            )
> +        )
> +    )

```suggestion
    return [g.vs["name"] for g in list_of_graphs if g.vs["name"]]
```
