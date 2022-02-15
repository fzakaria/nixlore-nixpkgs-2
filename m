From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Tue, 15 Feb 2022 20:35:28 +0000
Message-ID: <156808.c1040766956@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1040766956
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I've actually used the overlay / override solution in the past for a locally-maintained CUDA version of `jaxlib` but I like @samuela approach better for a number of reasons:
* No need for (not fully trivial) rebuilds of all JAX-related packages when switching `jaxlib` variants.
* Very clear and intuitive composability: just specify which `jaxlib` version you want in your `nix-shell` or derivation and you're done (compare that to https://github.com/NixOS/nixpkgs/issues/44426 and some of the solutions proposed).
* Matches the upstream approach - `jax` [doesn't depend on `jaxlib`](https://github.com/google/jax/blob/main/setup.py) in its core set of dependencies.
* If someone prefers to have `jax` bundled with `jaxlib` - then with the current approach it's pretty easy to produce such a derivation by composing `jax` and `jaxlib` of one's choice together, and then for all intents and purposes it will behave as if these were bundled originally, whereas doing the opposite (= unbundling them if they were originally bundled) is more difficult.

@dotlambda are there any particular issues that you see with this approach that outweigh the advantages listed above?
