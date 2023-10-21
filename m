From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 21 Oct 2023 16:16:19 +0000
Message-ID: <122608.rc1367754063@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc985567953@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc985567953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1367754063
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/split_paths.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/split_paths.py
> @@ -0,0 +1,226 @@
> [...]
> +
> +
> +@curry
> +def remove_added_root(added_root_name, graph):
> +    """Remove vertex with given name, returning copy of input graph if vertex
> +    with given name is found in the graph
> +    """
> +    added_root = find_vertex_by_name_or_none(graph)(added_root_name)

how about move `added_root_name` to top level, rename it to `fake_root_name`, like so:

```python
fake_root_name = "__root__"
```

and then call this function `remove_fake_root`?

as this function goes in tandem with `add_root` (to be renamed: `coerce_to_singly_rooted_graph`) the `added_root_name` param would be removed there as well
