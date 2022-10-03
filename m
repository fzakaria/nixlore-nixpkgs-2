From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 09:23:41 +0000
Message-ID: <122608.rc985560219@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985560219
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/lib.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/lib.py
> @@ -0,0 +1,329 @@
> [...]
> +
> +
> +def directed_graph(edges, vertices=None, vertex_attrs=[]):
> +    graph = igraph.Graph.TupleList(edges, directed=True)
> +
> +    # Add detached vertices (without edges) if any.
> +    if vertices is not None:
> +        graph = graph + vertices

ditto, empty list instead of `None`.
