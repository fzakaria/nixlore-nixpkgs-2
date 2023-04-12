From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 22:37:20 +0000
Message-ID: <225661.rc1164724795@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1164589041@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1164589041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164724795
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/stdenv.nix b/pkgs/development/compilers/cudatoolkit/stdenv.nix
> @@ -1,17 +1,27 @@
> [...]
> +
> +      # This option is for clang's libcxx, but we (ab)use it for gcc's libstdc++.
> +      # Note that libstdc++ maintains forward-compatibility: if we load a newer
> +      # libstdc++ into the process, we can still use libraries built against an
> +      # older libstdc++. This, in practice, means that we should use libstdc++ from
> +      # the same stdenv that the rest of nixpkgs uses.
> +      # We currently do not try to support anything other than gcc and linux.
> +      libcxx = nixpkgsCompatibleLibstdcxx;

> Thankfully, `backendStdenv.cc.cc` does not really link to its `.lib` and happily picks up any libstdc++ we put in downstream package's `buildInputs`... unless they are built with Bazel

Oh, interesting...

In general I'd think that your propagated deps would make their way into the linkopts that Bazel uses (propagatedDeps should [get picked up by the `bintools` stdenv hooks](https://github.com/NixOS/nixpkgs/blob/82fa717f858db423d0275dfe028352424b29fce4/pkgs/stdenv/generic/setup.sh#L491-L606) and [added to `NIX_LDFLAGS`](https://github.com/NixOS/nixpkgs/blob/f224a4f1b32b3e813783d22de54e231cd8ea2448/pkgs/build-support/bintools-wrapper/setup-hook.sh#L11-L30) which `buildBazelPackage` [should map to `linkopts`](https://github.com/NixOS/nixpkgs/blob/fc6da83c94885b34a2691809d0afedf0711c19be/pkgs/build-support/build-bazel-package/default.nix#L232-L249)).

Maybe it's an ordering thing? I think normally things specified in the `NIX_LDFLAGS` env var [would have precedence over flags in `libc-ldflags`](https://github.com/NixOS/nixpkgs/blob/86a387351acf96b7137f5f385d978bf3681c7239/pkgs/build-support/bintools-wrapper/add-flags.sh#L18-L27); with Bazel's `linkopts` this wouldn't be the case.

Easiest way to test would be to add `NIX_LDFLAGS` as an `action_env` in the Bazel options I think.
