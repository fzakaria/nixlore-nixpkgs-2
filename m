From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 09:01:39 +0000
Message-ID: <122608.rc985539994@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985539994
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/flatten_references_graph.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/flatten_references_graph.py
> @@ -0,0 +1,45 @@
> [...]
> +)
> +
> +from .pipe import pipe
> +
> +MAX_LAYERS = 127
> +
> +
> +def create_list_of_lists_of_strings(deeply_nested_lists_or_dicts_of_graphs):

This functions name seems much more generic than what it is. It expects a specific kind of things, and what it returns has a meaning other than being a `list_of_lists_of_strings`. So maybe we need a better name and some docs here? Or better, we can type the objects it takes and returns, so it looks like (not sure about what it actually does so I just made something up)
```
# Takes a possibly deeply nested list or dict containing graphs, and returns a list of
# layers.
def graphs_to_layers(graphs) -> List<List<Layer>>
```
