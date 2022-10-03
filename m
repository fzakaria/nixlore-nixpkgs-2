From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 09:30:16 +0000
Message-ID: <122608.rc985566144@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985566144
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
> +def add_root(added_root_name, graph):
> +    """Add single root to the graph connected to all existing roots.
> +
> +    If graph has only one root, return the graph unchanged and the name
> +    of the root vertex.

Weird API, right? Why does it behave differently when there's only one root? Maybe this function should always add the root, and the caller can decide whether to call it.
