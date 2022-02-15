From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Tue, 15 Feb 2022 22:28:28 +0000
Message-ID: <156808.c1040861372@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1040861372
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about using packageOverrides in your shell.nix wouldn't work?

`packageOverrides` is too complex. Esp. for what is effectively the normative use-case of this particular piece of software; the vast majority of people want to use `jaxlibWithCuda`, not `jaxlib`. The average ML researcher is not excited about building/packaging/installing software. They want something that "just works". It can't be more complicated than the `pip install` that they're accustomed to.

`packageOverrides` also presents an issue when writing scripts with nix-shell shebang lines. Even if it's technically possible, it would certainly be messy.

> If you want cached packages then you could put all packages built with jaxlibWithCuda on cachix.

This means every package in the JAX ecosystem ever. It's just too much. Even forgetting about the compute costs, it would make CI much messier.  Especially considering that upstream was very intentional in making the design decision to avoid this problem.

Bear in mind that we've only been considering the CPU and GPU versions of jaxlib, but there's a TPU version as well that's not even packaged yet! As new specialized DL hardware is developed other versions will likely be created as well.

> This is a debate between purity and convenience and I'd go with purity because I don't wanna be hit by bad decisions later on.

As with any software project, it's always possible that we may run into unforeseen complications in the future. And if/when that happens, I think it would be a more appropriate time to have this conversation. The current design works well for the road bumps that we've hit up to this point. And as @ndl mentioned, the modularity of our current design is strictly more flexible than putting `jaxlib` in `propagatedBuildInputs`, meaning that the transition in that direction would be much easier than the other way around.
