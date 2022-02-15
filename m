From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Tue, 15 Feb 2022 21:37:54 +0000
Message-ID: <156808.c1040819516@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1040819516
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are there any particular issues that you see with this approach that outweigh the advantages listed above?

Any package that depends on a package that depends on a package that ... that uses jax needs to have jaxlib in its buildInputs.

> * Matches the upstream approach - `jax` [doesn't depend on `jaxlib`](https://github.com/google/jax/blob/main/setup.py) in its core set of dependencies.

If you want to be able to switch out packages without rebuilding its reverse dependencies (like upstream wants you to be able to) then you should use something other than Nix.
