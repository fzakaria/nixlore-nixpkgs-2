From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Wed, 26 May 2021 09:45:18 +0000
Message-ID: <122608.c848629415@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-848629415
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still a bit concerned about the need for this amount of configuration. The capability is probably great for power users who will be able to fine tune their images and it's very useful for experimentation. I just don't want people to have to become power users.

Perhaps I have given up too soon on optimization (in the math sense) when thinking about the split_paths approach. I've mentioned before that it optimizes for minimizing changes between updates of the same image as opposed to popularity_contest which optimizes for cross-image sharing. I didn't make the extra step to formalize that though. There's no reason it can't be done though, so a fully automatic split_paths may still be possible.

Having a good algorithm without configuration should alleviate any DSL issues.

A fully automatic split_paths could split layers one at a time, selecting the optimal split in each iteration. If we find a good definition of optimal we don't need any configuration at all. If it does not work great in some cases, we can let the user adjust the metric instead of making the whole thing manual.

At a high level, for every split we're looking to maximize the expected saved cost of transmission.

max_path_ ∈ nodes(_graph_)  P(change in _path_) * cost_of_change_graph_,_layers_(_path_))

where P(change in _path_) is the probability that _path_ changes between versions of the image
and cost_of_change is the cost of transmitting the layers that need to be transmitted when _path_ changes.

This seems to be an accurate representation of what we're trying to achieve.
To use it, we need to define the two functions. cost_of_change is the most tractable one. The sum of the size of the changed layers is a good approximation. I don't think we need to account for per-layer overhead, partly because I don't expect the algorithm to produce small layers.

cost_of_change_graph_,_layers_(_path_) = size(intersect(split_at_graph_(_layers_, _path_), _layers_))

Here, split_at performs the split according to `split_paths` and gives all the dependents of `_path_` a new identity, so the intersect function can do its job. This is why we need _graph_ as well as _layers_.

So far, this seems to be accurate. P(change in _path_) is by far the most unpredictable one. One approximation is to assume that each byte in the closure is equally likely to change. Compared to an equal probability for all paths, this seems reasonable because big paths have more entropy. It will also have the effect of putting the small config files near the root together in the "rest" layer, not wasting layers. It also doesn't favor putting small dependencies in layers. However, because they're deeper down, those will be grouped according to the needs of the bigger paths, as a consequence of how `split_paths` works.

> We could make a version of `pipe` which would give the same result without user having to add `flatten` and `map` manually.

While writing the above, I've assumed the `split_paths` to apply to all layers, like in the "list transformer" (as in Haskell) pipe you suggest; not just the layer containing _path_. I'm not sure if we need the commutativity of this variation though, because we apply the iterations of it in a deterministic order that isn't too arbitrary either. Perhaps splitting less per `split_paths` operation is good because it leaves more layers to be decided by the optimization step instead. I can't judge which is better at this point.

>  it can make it difficult to apply operations like `popularity_contest` to only one specific layer. In some cases the layers where not ordered in the way I'd like them to (which matters if you want to apply `limit_layers` to the final result).

The necessity of this seems to ultimately stem from the desire to use as many layers as possible without having too much configuration. Automatic iterated split_paths is also automatic and can just stop at the configured maximum. I hope we don't need to combine multiple automatic algorithms.

Just a side note, if you could generate a graphviz graph in a `passthru` attribute, that would be very useful when trying to understand real-world images. [Clusters](https://www.graphviz.org/Gallery/directed/cluster.html) seem like a perfect match for layers.
