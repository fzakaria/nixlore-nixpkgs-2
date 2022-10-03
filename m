From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 09:19:40 +0000
Message-ID: <122608.rc985556621@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985556621
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/flatten_references_graph.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/flatten_references_graph.py
> @@ -0,0 +1,45 @@
> [...]
> +        exclude_paths = frozenset(exclude_paths)
> +        references_graph = tlz.compose(
> +            tlz.map(over(
> +                "references",
> +                lambda xs: frozenset(xs).difference(exclude_paths)
> +            )),
> +            tlz.remove(lambda node: node["path"] in exclude_paths)
> +        )(references_graph)

I haven't used `toolz` before, but even as a Haskeller I find FP idioms on Python very unreadable.

To understand this piece of code, I had to look at definition of `over`, then go to `toolz` and search for what `assoc` does. We are already on an obscure corner of Nixpkgs, three different of programming languages deep (Nix>Shell>Python), generating Docker images by hand, while doing graph algorithms, so we already are waay over our complexity budget, so preferably we shouldn't add a functional programming library on top.

I find using list comprehensions in Python goes a long way. If not, just for-loop's appending to a list. I don't know what the above code does, but is it vaguely:

```suggestion
        filtered_graph = []
        for graph in references_graph:
             if i["path"] in exclude_paths: continue
             filtered_refs = graph["references"] // exclude_paths
             filtered_graph.append(dict(**graph, references=filtered_refs))
```
