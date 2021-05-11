From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 11 May 2021 17:15:05 +0000
Message-ID: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow customisation of the algorithm used to convert nix references graph (created from docker image contents) to docker layers.

A collection of building blocks (python functions) is provided, which can be assembled into a processing pipeline by specifying a list of operations (and their initial arguments) via a `nix` lang list.

A graph of nix references is first converted into a python [`igraph.Graph`](https://igraph.org/python/doc/api/igraph.Graph.html) object (with each vertex representing a nix path), and then fed into the user defined pipeline. Each stage in the pipeline represents a function call, with initial arguments specified by in nix, and the last argument being the result of the previous stage in the pipeline (or the initial Graph object).

Each step of the pipeline is expected to produce a data structure consisting of arbitrarily nested lists/dicts with Graph objects (representing docker layers) at it's leafs. The result of the last stage in the pipeline is recursively flattened (with each dict converted into list of values), until a flat list of Graphs remains. This is then output as a json array of arrays (each Graph converted into an array of paths).

This functionality is made available via new `layeringPipeline` argument to the `streamLayeredImage`/`buildLayeredImage` functions. The default value of the argument has been chosen to to preserve current layering behaviour.

Functions available to use in the pipeline:
- `popularity_contest`: sorts paths by popularity, with each path put in it's own layer. This, when followed by `limit_layers`, results in layers identical to current implementation (implementation copied and adapted from [closure-graph.py](https://github.com/NixOS/nixpkgs/blob/ca26ea50d66737922d0edfaaf07449576ece7f8c/pkgs/build-support/references-by-popularity/closure-graph.py)).
- `subcomponent_out`: splits given nix references graph into 2 graphs (preserving edges within each sub-graph):
  - `main`: includes specified paths and all of their dependencies (including transitive)
  - `rest`: all remaining paths
- `subcomponent_in`: similar to the above but `main` output includes dependants of the provided paths (instead of dependencies)
- `split_paths`: implements [idea described by](https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-755243888) @roberth, by removing edges targeting given paths, and splitting resulting graph into 3:
  - `main`: specified paths + their dependencies - `common` paths (see below)
  - `common`: paths which can be reached from both the specified paths and any of the remaining roots of the input graph
  - 'rest': paths which cannot be reached from the specified paths
- `limit_layers`: limits the number of layers to desired amount by combining excess layers from the end of the list into one
- `reverse`: reverses given list of layers. This, if inserted between `popularity_contest` and `limit_layers`, achieves the same result as `layeredStrategies.popularityWeightedTop` from [this PR](https://github.com/NixOS/nixpkgs/pull/116446).
- `split_every`: splits given graph into layers with given number of paths each (apart from the last layer, which might contain less paths).
- `remove_paths`: removes vertices corresponding to given paths from a Graph (most likely not a good idea to use this apart for removing roots)
- `over`: maps given function over a value of a given key in a dict. Similar to `over` from [haskell lenses](https://hackage.haskell.org/package/lens-4.17.1/docs/Control-Lens-Setter.html#v:over), or [ramda](https://ramdajs.com/docs/#over). Useful for applying further transformations to selected sub-graph in the result of `subcomponent_out/in` or `split_paths`.
- `map`: map given function over all elements of a list

### Some images to demonstrates behaviour of `subcomponent_out/in` and `split_paths`.

Given the following input graph, and `paths` argument set to `["A"]`:
![plot_subcomponent_out_0_input](https://user-images.githubusercontent.com/330177/117853950-e441af00-b280-11eb-8dde-137c01e4ddb6.png)

#### Result of `subcomponent_out`:
![plot_subcomponent_out_0_result](https://user-images.githubusercontent.com/330177/117853988-eefc4400-b280-11eb-9cee-0c21ed6b04e3.png)

With `main` output consisting of the green vertices and `rest` of red.

#### Result of `subcomponent_in`:
![plot_subcomponent_in_0_result](https://user-images.githubusercontent.com/330177/117854049-ff142380-b280-11eb-9557-a0b210b90abb.png)

Colours: as above.

#### Result of `split_paths`:
![plot_split_paths_0_result](https://user-images.githubusercontent.com/330177/117854072-050a0480-b281-11eb-9ea2-9146345f5627.png)

`main` - green
`common` - purple
`rest` - red.

Note the edge removed from the graph above. The `common` sub-graph is calculated by taking an intersection of the sub-graph formed by vertices which can be reached from `A` and one which can be reached from `Root`. If `A` was the root, then both `common` and `rest` would be empty.

##### Example of a custom layeringPipeline

Used to package an application written in python, optimising for sharing layers between rebuilds of the same image (but also with a [layer containing python runtime with all it's dependencies](https://github.com/adrian-gierakowski/nix-docker-custom-layering-strategy-example/blob/119c15a98a16b9b85d676d9ea86ce231d7306d55/store-layers.json#L2-L19), which can be shared between images of different application built on top of the same version of python).

The pipeline: https://github.com/adrian-gierakowski/nix-docker-custom-layering-strategy-example/blob/6eec668c4ef19b09926d8b53b7003575a115273e/default.nix#L42-L108
The resulting docker layers: https://github.com/adrian-gierakowski/nix-docker-custom-layering-strategy-example/blob/119c15a98a16b9b85d676d9ea86ce231d7306d55/store-layers.json

##### TODOs:
- [ ] write proper documentation
- [ ] add integration tests
- [ ] better error messages when user defined pipeline is invalid. We can detect 'syntactic' errors, invalid function names and number/types of arguments. Currently there is none of this, user will simply get a cryptic error throw by python if something doesn't line up.
- [ ] consider if names of `subcomponent_out/in` and `split_paths` could be improved. The former are based on [corresponding method of igraph.Graph class](https://igraph.org/python/doc/api/igraph._igraph.GraphBase.html#subcomponent) and the latter is the first thing that came to mind when I started working on it.
- [ ] `split_every`: allow customising to walk the graph in depth-first or breath-first mode (currently it's simply iterates the vertices in the order in which they are stored in the igraph.Graph object, which is a bit arbitrary and probably not very useful).
- [ ] remove code duplication between existing [references-by-popularity](https://github.com/NixOS/nixpkgs/blob/ca26ea50d66737922d0edfaaf07449576ece7f8c/pkgs/build-support/references-by-popularity) and the new `flatten-references-graph` (probably by implementing the first in terms of the latter).

###### Motivation for this change

Current algorithm for grouping nix paths into layers is optimised for a specific use case (sharing layers between unrelated images), but it pessimisms others. For example the reuse of layers between consecutive rebuilds of images in which amount of nix paths exceeds maxLayers. This significantly slows down development of applications with large number of dependencies (where each dep is a separate nix path).

The need for customising the layering algorithm has been highlighted in a couple of issues:
https://github.com/NixOS/nixpkgs/pull/116446
https://github.com/NixOS/nixpkgs/issues/48462

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122608
base-commit: 172cb3ef53e126bf2a81b00667e5c0c351dd0476
