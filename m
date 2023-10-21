From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 21 Oct 2023 16:12:14 +0000
Message-ID: <122608.rc1367753653@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc985566144@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc985566144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1367753653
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
> +def add_root(added_root_name, graph):
> +    """Add single root to the graph connected to all existing roots.
> +
> +    If graph has only one root, return the graph unchanged and the name
> +    of the root vertex.

I think I should have named it: `coerce_to_singly_rooted_graph`, and then the implementation would make sense
