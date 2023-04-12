From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 20:04:27 +0000
Message-ID: <225661.rc1164589041@nixpkgs.nixlore.dev>
In-Reply-To: <225661.patch.ad0606288bde@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.patch.ad0606288bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164589041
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

Unfortunately I don't think `libcxx` here has the semantics you're looking for.

`nixpkgsCompatibleLibstdcxx` _is_ added to `propagatedDeps` but I think that's it; If you look in `cc-wrapper`, `libcxx` is only consulted for `libc++` include paths when `libcxx.isLLVM` is present and true:
https://github.com/NixOS/nixpkgs/blob/82fa717f858db423d0275dfe028352424b29fce4/pkgs/build-support/cc-wrapper/default.nix#L372-L388

Even if `nixpkgsCompatibleLibstdcxx.isLLVM` were present and true this wouldn't work as intended; the logic for `libcxx` in `cc-wrapper` (i.e. `-stdlib`, `cxxabi`, `include/c++/v1`) really is specific to `clang` and `libc++`.

Further, setting `libcxx` does not inhibit `cc-wrapper` from tacking on the gcc library paths where the `cc`'s libraries (i.e. `libstdc++` and friends) to `cflags`/`ldflags`.

---

Unfortunately I don't think `cc-wrapper` as it exists today has the right knobs to support this use case (`cc = gcc` but `libstdc++` from a different gcc) but I think we can get pretty close with `useCcForLibs` and `gccForLibs = gccFromWhichYouWantToGrabLibstdcxx`. Here's a quick PoC (imperfect -- it seems to lose `libc` headers somehow -- but hopefully gets the point across): https://github.com/NixOS/nixpkgs/commit/dc6a8f9f7912363577e11520bafa040c0db14359

Note that with the commit above, using `"${np.cudaPackages.backendStdenv.cc}/bin/g++` to compile binaries results in them being linked against `libstdc++` from `gcc12` (observable by running `ldd` on the binaries). With the PR as it exists right now, such binaries are still linked against `libstdc++` from `backendStdenv.cc.cc`.

Depending on what the requirement here is (just a newer `libstdc++`? compiler builtins like `libgcc_s` too? etc) getting cc-wrapper to support this use case might make more sense than adding link options for the desired `libstdc++` to packages in an ad-hoc way.
