From: "dalpd" <dalpd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-vis: Disable library profiling
Date: Thu, 21 Oct 2021 10:13:47 +0000
Message-ID: <142425.c948462745@nixpkgs.nixlore.dev>
In-Reply-To: <142425@nixpkgs.nixlore.dev>
References: <142425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142425#issuecomment-948462745
X-GitHub-Login: dalpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That’s good to hear!
> 
> `ghc-vis` is a library, but typically used in GHCi, so adding `graphviz` to the `propagatedBuildInputs` should work at least in most cases, shouldn’t it?

I believe I also tried that before but I don't think that was the case.

I think the reason why `dot` should be present in the shell is because `ghc-vis` is [calling](https://github.com/def-/ghc-vis/blob/7b93f3aa80c8e5dad356f62babec861a67e20948/src/GHC/Vis/View/Graph/Parser.hs#L126) [`Data.GraphViz.Commands.graphvizWithHandle`](https://hackage.haskell.org/package/graphviz-2999.20.1.0/docs/src/Data.GraphViz.Commands.html#graphvizWithHandle) which in turn calls [`System.Process.runInteractiveProcess`](https://hackage.haskell.org/package/process-1.6.13.2/docs/src/System.Process.html#runInteractiveProcess) and that's where everything goes wrong if you don't have `dot` available.
