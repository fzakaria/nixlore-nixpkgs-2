From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 01 Jun 2023 11:12:25 +0000
Message-ID: <227145.c1571851457@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1571851457
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> partially initialized module

Have you tried looking at the closure of `python3Packages.jax`?
I suppose the first step would be to confirm that there's only one `jax` and only one `jaxlib` visible.

At the coarsest level, I'd check how many `jax`es are in `nix-tree --derivation $(nix path-info --derivation .#python3Packages.jax)`.
I'd also print out `PYTHONPATH`s before running python that does `import jax`
