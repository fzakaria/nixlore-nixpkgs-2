From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 09:31:58 +0000
Message-ID: <122608.rc985567953@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985567953
X-GitHub-Login: utdemir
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

The name tells me that it'd remove an added root, but it actually removes any vertex. Why does it have `added_root` in the name?
