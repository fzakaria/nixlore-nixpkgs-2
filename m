From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpython: enable conservative performance improvement that doesn't harm reproducibility
Date: Wed, 26 May 2021 12:22:26 +0000
Message-ID: <124416.c848723714@nixpkgs.nixlore.dev>
In-Reply-To: <124416@nixpkgs.nixlore.dev>
References: <124416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124416#issuecomment-848723714
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LTO usually involves compiler-specific bintools to work, so we should make sure all required are available with all our stdenvs. The linker is usually not a problem because we load a plugin for that (i. e. clang LTO works with the GNU linker), but instead of the respective default `ar` we need to make sure we can use `gcc-ar` and `llvm-ar` respectively.

* For gcc this is not complicated at all: `gcc.out` or rather `stdenv.cc.cc.out` contains `gcc-ar` etc. in its `bin` directory and should be in `PATH` by default. cpython doesn't seem to care about `gcc-ar` though, it either just works or we'll have to override that.
* For clang it is a bit more complicated because we have different kinds of stdenvs using it and `llvm-ar` belongs to the llvm package (or our `bintools` pseudo package which symlinks to llvm).
    * If `stdenv.hostPlatform.linker == "lld"` `stdenv.cc.bintools.bintools` will contain `llvm-ar` etc. and should be in `PATH` automatically. This should is the case for e. g. `pkgsLLVM`
    * In all other cases we need to get `llvm-ar` etc. from llvm somehow. `clang-unwrapped` exposes the llvm version it uses via a passthru attribute, so we'd need to add `stdenv.cc.cc.libllvm.out` to `nativeBuildInputs` or equivalent. This case should be matched by `stdenv.hostPlatform.linker != "lld" && stdenv.cc.isClang`.

I can (sanity) check compilation in `pkgsLLVM` for the `useLLVM` stdenv, but would expect it to work. Darwin may be a bit of trouble and using `llvmPackages.stdenv`.

~~Edit: Just seen @andir already did the change for darwin, I'll check `pkgsLLVM`, but if it wasn't working before it should now definitely.~~

Edit: Seems like we (llvm?) doesn't have a plugin for the `cctools` linker so likely we'd either need to swap out the stdenv to one with lld or disable LTO on darwin.
