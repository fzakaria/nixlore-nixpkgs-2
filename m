From: "rihardsk" <rihardsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Fri, 11 Mar 2022 10:30:14 +0000
Message-ID: <122608.c1064982837@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-1064982837
X-GitHub-Login: rihardsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this PR in one project and thought it might be useful to post some error tracebacks I've been encountering, in case this PR is ever finished:
```
building '/nix/store/lc5jf8pjg92gcjzdmgah7a9hl9aav558-docker-make-layers.drv'...
Traceback (most recent call last):
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/bin/.flatten_references_graph-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/__main__.py", line 44, in main
    print(main_impl(file_path))
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/__main__.py", line 24, in main_impl
    result = flatten_references_graph(
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/flatten_references_graph.py", line 36, in flatten_references_graph
    return create_list_of_lists_of_strings(pipe(
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/flatten_references_graph.py", line 17, in create_list_of_lists_of_strings
    return list(tlz.map(
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/lib.py", line 275, in flatten
    yield from flatten(x)
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/lib.py", line 275, in flatten
    yield from flatten(x)
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/lib.py", line 275, in flatten
    yield from flatten(x)
  [Previous line repeated 3 more times]
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/lib.py", line 273, in flatten
    for x in xs:
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/lib.py", line 299, in <lambda>
    (lambda: (yield merge_graphs(graphs_iterator)))()
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/lib.py", line 256, in merge_graphs
    return tlz.reduce(lambda acc, g: acc + g, graphs)
  File "/nix/store/b6wvrfxrl3cbqi8vdld63mah9d11p067-python3.8-toolz-0.11.1/lib/python3.8/site-packages/toolz/functoolz.py", line 303, in __call__
    return self._partial(*args, **kwargs)
TypeError: reduce() of empty sequence with no initial value
error: builder for '/nix/store/lc5jf8pjg92gcjzdmgah7a9hl9aav558-docker-make-layers.drv' failed with exit code 1
```
I've encountered this quite a few times but I'm not certain what causes it. It happens when specifying stuff for some dependencies and not for others. It's probably related to how many dependencies are contained in the "main" and "rest" parts of splits.

I know that this PR might be obsolete and there now seem to be some other PRs tackling the same problem. In case it isn't obsolete and somebody decides to tackle this again, I hope the stacktraces help.

EDIT: it seems that the error is caused by "popularity_contest" strategy having a "layer_limit" set that is higher than the actual number of dependencies in the subgraph.
