From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-multiplatform.gcc13 (and other cross-builds) fail to build due to gcc version mismatch
Date: Mon, 24 Jul 2023 10:55:24 +0000
Message-ID: <244871.c1647684025@nixpkgs.nixlore.dev>
In-Reply-To: <244871@nixpkgs.nixlore.dev>
References: <244871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244871#issuecomment-1647684025
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this is basically a special case of a more general problem with nixpkgs:

- https://github.com/NixOS/nixpkgs/issues/245168

For this *particular* case, the solution -- for now -- is to not use `pkgsCross` for this.  Instead, instantiate `nixpkgs` explicitly, passing an overlay.  In other words, instead of

```
nix-instantiate . -A pkgsCross.aarch64-multiplatform.gcc13
```

you should use https://github.com/NixOS/nixpkgs/pull/245169 and

```
nix-instantiate . -A gcc13 \
  --argstr crossSystem "aarch64-linux" \
  --arg overlays '[(final: prev: final.lib.optionalAttrs (with prev.stdenv; hostPlatform!=targetPlatform) { default-gcc-version = 13; })]'
```

The important part here is that `gcc.libc.stdenv.cc.cc.version` needs to exactly match `gcc.version`.  In prose, this means that the `glibc` which is passed as the `libc` argument to `gcc` must have been compiled by exactly the same version of `gcc`.  This is because `glibc` is linked against the `libgcc` that came from the `gcc` that compiled it.

- We meet this requirement in the native bootstrap by using the same source code for both `xgcc` and `gcc`.
- We meet this requirement in a `(build==host)!=target` compiler by using the same `gcc` for both `gccWithoutTargetLibc` and `gcc`.

However for a `build!=(host==target)` compiler *which is not the default gcc version*, the final compiler will be a non-default version, but we have no way to tell `pkgsCross` to compile it using something other than the default version (i.e. https://github.com/NixOS/nixpkgs/issues/245168).  So we don't have any way to satisfy the requirement.  So the best we can do for now is to simply *change the default*.
