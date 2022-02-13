From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jax: 0.2.28 -> 0.3.0
Date: Sun, 13 Feb 2022 20:35:14 +0000
Message-ID: <159099.rc805411705@nixpkgs.nixlore.dev>
In-Reply-To: <159099.rc805208999@nixpkgs.nixlore.dev>
References: <159099@nixpkgs.nixlore.dev> <159099.rc805208999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159099#discussion_r805411705
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -108,7 +108,8 @@ let
>        libjpeg_turbo
>        numpy
>        pkgs.flatbuffers
> -      pkgs.protobuf
> +      # See https://github.com/google/jax/issues/9534.
> +      pkgs.protobuf3_12

Just to clarify - I'm not concerned about Python `protobuf` versions conflict but about the underlying `.so` libraries conflict. 

The resulting Python `.so` extensions for `jaxlib` contain the reference to `libprotobuf.so`:

```
ldd /nix/store/lqv8zg74ha8zw33kkr4ybh05zd27qiin-python3.9-jaxlib-0.1.75/lib/python3.9/site-packages/jaxlib/xla_extension.so | grep protobuf
```
should show smth like

```
libprotobuf.so.30 => /nix/store/kyajg85hhf8anb8rk0j5dpg9ma9yyyxk-protobuf-3.19.3/lib/libprotobuf.so.30
```

In addition, if you run the following command:
```
LD_DEBUG=files nix-shell -p "with (import ./.{}); python3.withPackages(ps: [ ps.jaxlib ps.jax ])" --run "python3 -c 'import jax.numpy as jnp; jnp.random()'" 2>&1 | grep protobuf.so
```
you'll get the output that looks like this:
```
calling init: /nix/store/kyajg85hhf8anb8rk0j5dpg9ma9yyyxk-protobuf-3.19.3/lib/libprotobuf.so.30
```

This demonstrates that importing and using `jax` (which, in turn, will import and use `jaxlib`) will cause `libprotobuf.so` to be loaded into the process.

Now, if there's another package that also uses `libprotobuf.so` (either Python `protobuf` implementation or any other package that links to `libprotobuf.so`), which `libprotobuf.so` gets imported depends on the import order of the packages. If they all import the same `libprotobuf.so` - that doesn't matter, but if the versions are different - you might get some "interesting" (and somewhat hard to debug) issues.

Now, I don't want to block your PR based on this - fully hypothetical ATM - scenario, just explaining what I meant in my comments above and what types of problematic scenarios _might_ surface :-)
