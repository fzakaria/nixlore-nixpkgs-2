From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Tue, 11 Jul 2023 09:06:40 +0000
Message-ID: <227145.c1630446345@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1630446345
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the problem comes from jaxlib.
Here is the experiment I did. From this PR (jax, jaxlib and jaxlib-bin all at version 0.4.12), try to build numpyro:

### Try #1:
1. Build jaxlib
2. Build jax from jaxlib
3. Build numpyro from jax and jaxlib
-> numpyro tests fail (all the xdist workers crash)


### Try #2:
1. Build jaxlib-bin
2. Build jax **from jaxlib-bin**
3. Build numpyro from jax and **jaxlib-bin**
-> numpyro builds fine and tests succeed

I will try to do the same experiment with `tensorflow-datasets`.

EDIT: I observed the same behavior with `tensorflow-datasets`.

EDIT 2:
### Try #3:
1. Build jaxlib-bin
2. Build jax **from jaxlib-bin**
3. Build numpyro from jax and **jaxlib**
-> `numpyro` and `tensorflow-datasets` tests fail

### Try #4:
1. Build jaxlib
2. Build jax from **jaxlib**
3. Build numpyro from jax and **jaxlib-bin**
-> `numpyro` and `tensorflow-datasets` build fine and tests succeed

Hence, whether or not `jax` is built using `jaxlib` or `jaxlib-bin` has no effect.
However, those packages that depend on `jax` and `jaxlib` have their tests working only if `jaxlib-bin` is used instead of `jaxlib`

EDIT 3:
> Hence, whether or not `jax` is built using `jaxlib` or `jaxlib-bin` has no effect.

This is normal as the `jaxlib` is used only for testing puproses in the `jax` derivation.
It thus makes sense that this does not change anything.
