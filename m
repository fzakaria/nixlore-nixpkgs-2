From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 15 May 2021 19:39:13 +0000
Message-ID: <122608.c841713944@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-841713944
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> a little "DSL" of Nix functions in front of it
>
> Do you mean something like this:
>
> ```nix
> let
>   layeringPipeline = with pkgs.dockerTools.layeringDSL; compile [
>     (subcomponent_out [pkgs.python3])
>     (over "rest" (pipe [
>       (split_paths [ankisyncd])

Yes, something like this aligns more with what people expect from a nix file.

>> Perhaps we can also identify some usage patterns and exploit those to make it more intuitive.

Not sure anymore. Maybe try to limit the nesting instead?
At least for the splitting operations, the user specifies a path. This means that `over` calls aren't necessary to find the layer where the operation should be applied.
For `popularity_contest` we'll still need something like `over`, but I don't think that's a problem.
It also noticed that because of `over`, operations are applied to isolated parts of the graph, rather than the whole graph. I've tried running `split_paths` twice in the pipeline, without `over`, but that did not work.

I would expect this

`
nix-build --expr 'with import ./. {}; dockerMakeLayers { baseJson = writeText "json" "{}"; contentsList = [ hello figlet cowsay ]; pipeline = [ ["split_paths" [ hello ] ]   ["split_paths" [ figlet ] ] ]; }'
`

to work, but it ran into a

<details><summary>type error</summary>

```
Traceback (most recent call last):
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/bin/.flatten_references_graph-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/__main__.py", line 44, in main
    print(main_impl(file_path))
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/__main__.py", line 24, in main_impl
    result = flatten_references_graph(
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/flatten_references_graph.py", line 36, in flatten_references_graph
    return create_list_of_lists_of_strings(pipe(
  File "/nix/store/b6wvrfxrl3cbqi8vdld63mah9d11p067-python3.8-toolz-0.11.1/lib/python3.8/site-packages/toolz/functoolz.py", line 303, in __call__
    return self._partial(*args, **kwargs)
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/pipe.py", line 74, in pipe
    return tlz.pipe(
  File "/nix/store/b6wvrfxrl3cbqi8vdld63mah9d11p067-python3.8-toolz-0.11.1/lib/python3.8/site-packages/toolz/functoolz.py", line 627, in pipe
    data = func(data)
  File "/nix/store/b6wvrfxrl3cbqi8vdld63mah9d11p067-python3.8-toolz-0.11.1/lib/python3.8/site-packages/toolz/functoolz.py", line 303, in __call__
    return self._partial(*args, **kwargs)
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/split_paths.py", line 99, in split_paths
    split_path_indices = list(unnest_iterable(map(
  File "/nix/store/b6wvrfxrl3cbqi8vdld63mah9d11p067-python3.8-toolz-0.11.1/lib/python3.8/site-packages/toolz/functoolz.py", line 303, in __call__
    return self._partial(*args, **kwargs)
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/split_paths.py", line 78, in split_path_spec_to_indices
    vertex = find_vertex_by_name_or_none(graph)(split_path_spec)
  File "/nix/store/b6wvrfxrl3cbqi8vdld63mah9d11p067-python3.8-toolz-0.11.1/lib/python3.8/site-packages/toolz/functoolz.py", line 303, in __call__
    return self._partial(*args, **kwargs)
  File "/nix/store/3g9j2hw15zj4xdk45b3hzcy5i27inq57-flatten-references-graph-0.1.0/lib/python3.8/site-packages/flatten_references_graph/lib.py", line 100, in find_vertex_by_name_or_none
    return graph.vs.find(name)
AttributeError: 'dict' object has no attribute 'vs'
```

</details>

Let's simplify to a working example:

```
dockerMakeLayers { baseJson = writeText "json" "{}"; contentsList = [ hello figlet ]; pipeline = [ ["split_paths" [ hello ] ]    ]; }
```

This outputs a set of layers:

```nix
[ [hello]
  [libdn2 libunistring glibc]
  [figlet bash]
]
```

That is as expected; `main`, `common` and `rest`.
If I specify another `split_paths` in the pipeline, I would expect it to run for each layer and produce the following (with empty layers still in place to show how the result came to be (via `split_paths` and then a concatMap)

```nix
[ [hello] [] []
  [] [glibc] [libdn2 libunistring]
  [figlet bash] [] []
]
```

Here, split_paths has an effect on both `[libdn2 libunistring glibc]` and `[figlet bash]`. 

Whether my expectation is optimal is debatable. Perhaps it's better to apply it only to components that contain `split_paths` arguments, because it results in fewer layers. Otoh, splitting all layers has the benefit of commutativity, which could be really important when paths are in hash order (ie nondeterministic for practical purposes).

Could you try to make it possible, at least for the top-level pipeline, to allow operations to work on all components simultaneously? It seems that at least the splitting functions will behave like identities for components that are entirely unrelated to the argument path(s).


> > * splitting the python code into its own repo
> 
> I have no preference. Happy to do whatever you (and other maintainers) decide.

I vote to keep it all here.

> I copied over the code but haven't touched the original package since I wasn't sure if we should keep it around (within nixpkgs only dockerTools depended on it).

I'd consider the old script an internal implementation detail. If someone used it without `dockerTools`, they're better off forking it than using a wrapper that will bit rot.
