From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altgraph: init at 0.17.3
Date: Thu, 06 Apr 2023 01:17:35 +0000
Message-ID: <224856.rc1159194769@nixpkgs.nixlore.dev>
In-Reply-To: <224856.patch.3bdb5541a6f3@nixpkgs.nixlore.dev>
References: <224856@nixpkgs.nixlore.dev> <224856.patch.3bdb5541a6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224856#discussion_r1159194769
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altgraph/default.nix b/pkgs/development/python-modules/altgraph/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      altgraph is a fork of graphlib: a graph (network) package for constructing graphs,
> +      BFS and DFS traversals, topological sort, shortest paths, etc. with graphviz output.
> +      altgraph includes some additional usage of Python 2.6+ features and enhancements related to modulegraph and macholib.
> +    '';
> +    homepage = "https://altgraph.readthedocs.io/";
> +    downloadPage = "https://pypi.org/project/altgraph/";
> +    license = lib.licenses.mit;
> +    maintainers =[lib.maintainers.septem9er];

```suggestion
  meta = with lib; {
    changelog = "https://github.com/ronaldoussoren/altgraph/tags${version}";
    description = "A fork of graphlib: a graph (network) package for constructing graphs";
    longDescription = ''
      altgraph is a fork of graphlib: a graph (network) package for constructing graphs,
      BFS and DFS traversals, topological sort, shortest paths, etc. with graphviz output.
      altgraph includes some additional usage of Python 2.6+ features and enhancements related to modulegraph and macholib.
    '';
    homepage = "https://altgraph.readthedocs.io/";
    downloadPage = "https://pypi.org/project/altgraph/";
    license = licenses.mit;
    maintainers = with maintainers; [ septem9er ];
```
This makes it easier for others to add to the maintainer.
