From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 21 Oct 2023 15:09:40 +0000
Message-ID: <122608.rc1367744870@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc985541708@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc985541708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1367744870
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/flatten_references_graph.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/flatten_references_graph.py
> @@ -0,0 +1,45 @@
> [...]
> +                list_of_graphs
> +            )
> +        )
> +    )
> +
> +
> +def flatten_references_graph(references_graph, pipeline, exclude_paths=None):
> +    if exclude_paths is not None:

actually the conditional would still be there, it would simply change to `isEmpty(exclude_paths)` since if there is nothing to exclude, there is no point iterating the graph and making a copy of it

unless you can propose an algo which is be driven by `exclude_paths` and boils down to a no-op if it's empty
