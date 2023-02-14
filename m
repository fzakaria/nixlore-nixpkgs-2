From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cc-wrapper` does not pass `-stdlib=libc++` as part of `cxxflags`
Date: Tue, 14 Feb 2023 02:44:51 +0000
Message-ID: <191152.c1429029003@nixpkgs.nixlore.dev>
In-Reply-To: <191152@nixpkgs.nixlore.dev>
References: <191152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191152#issuecomment-1429029003
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into this [again today](https://gist.github.com/rrbutani/74efd7c99ae5f1b9a6737095aed73468); it seems like #151879 was actually a symptom of this issue (`libstdc++` paths were being added when trying to use `libc++`, breaking `include_next`).

`--gcc-toolchain` is what causes clang to include these directories; `--stdlib=libc++` inhibits this.

Both removing `--gcc-toolchain` **or** adding in `--stdlib=libc++` are sufficient to fix this specific issue (i.e. compiling C++ code with `clang++` with libc++).

As noted in `cc-wrapper`, dropping `--gcc-toolchain` is a little fraught and probably is not something we want to do when using `libc++` because it also affects `compiler-rt` vs. `libgcc_s`:
https://github.com/NixOS/nixpkgs/blob/d23c0dae4f091d206f08c391f86b40e51bea9862/pkgs/build-support/cc-wrapper/default.nix#L312-L325

#151879 was fixed by #153963 which went the route of patching clang to add [`-nostdlibinc`](https://clang.llvm.org/docs/CommandGuide/clang.html#preprocessor-options) unconditionally to the command line arguments, effectively making it so that `--gcc-toolchain` does not influence the include directories at all (this doesn't break the `clang++` + `libstdc++` use case because `cc-wrapper` handles adding in the appropriate flags for that: [1](https://github.com/NixOS/nixpkgs/blob/d23c0dae4f091d206f08c391f86b40e51bea9862/pkgs/build-support/cc-wrapper/default.nix#L302-L310), [2](https://github.com/NixOS/nixpkgs/blob/d23c0dae4f091d206f08c391f86b40e51bea9862/pkgs/build-support/cc-wrapper/default.nix#L368-L375)). This also has the additional upside that `clang` will be inhibited from searching FHS directories like `/usr/lib` for `libstdc++` headers.

Unfortunately #153963 did have the side-effect of inadvertently breaking the **`clang`** + `libstdc++` workflow (note: `clang`, not `clang++`, for compiling C++ code; this is, unfortunately, something that some build tools like `bazel` do; we get around this [in `nixpkgs`](https://github.com/NixOS/nixpkgs/blob/841bcc7a249235d5a353ba2f6a8be0aae6333b03/pkgs/build-support/build-bazel-package/default.nix#L218-L221) but it seems better to just have the nixpkgs `cc`/`c++` behave like they do elsewhere) because `cc-wrapper` only appends the `libstdc++` flags to `cxxflags`. Previously, when using `clang` and `libstdc++`, `clang` would fill in those `libstdc++` flags in for us (when building C++ code) via the `--gcc-toolchain` flag; passing in `-nostdlibinc` "broke" this.

~(Note that the `clang` + `libc++` flow was actually, amusingly, fixed by #153963; prior to the change, `clang` would fill in the `libstdc++` dirs on top of the `libc++` dirs because there was no `-nostdlibinc` to inhibit it from doing so. Unlike `clang` + `libstdc++` the `cc-wrapper` machinery would effectively _always_ add in the `libc++` include and link dirs (via `NIX_LDFLAGS`) because of [how they're added to `cc`](https://github.com/NixOS/nixpkgs/blob/d23c0dae4f091d206f08c391f86b40e51bea9862/pkgs/build-support/cc-wrapper/default.nix#L271).)~
EDIT: this doesn't appear to be true; we need to have the `include/c++/v1` dir included which only seems to be added [here](https://github.com/NixOS/nixpkgs/blob/d23c0dae4f091d206f08c391f86b40e51bea9862/pkgs/build-support/cc-wrapper/default.nix#L377) (i.e. for `clang++`: [1](https://github.com/NixOS/nixpkgs/blob/286f868a5c13bb665441c7152cf1ed0cc6301467/pkgs/build-support/cc-wrapper/add-flags.sh#L58-L60), [2](https://github.com/NixOS/nixpkgs/blob/de60d387a0e5737375ee61848872b1c8353f945e/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L123-L155), [3](https://github.com/NixOS/nixpkgs/blob/de60d387a0e5737375ee61848872b1c8353f945e/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L28))

----

I think the bottom line is that we've got a matrix of toolchains and use cases we want to support (`gcc` or `g++` or `clang` or `clang++`, `libstdc++` or `libc++`) and a bunch of knobs we can turn (`--stdlib`, `-nostdlibinc`, `--gcc-toolchain`).

Also worth noting is that as of this writing LLVM 15 does *not* include the fix in #153963 though it probably should; I was mistaken and #151879 *is* observable with `llvmPackages_15.libcxxStdenv` though _not_ when using `clang` instead of `clang++` (because `-nostdlibinc` isn't present and because the include dir for `libc++` with `include/c++/v1` isn't present, `clang` ends up using `libstdc++` in this case, incorrectly).

I think that:
  - we do want the patch that implicitly applies `-nostdlibinc` (#153963) because it also prevents `clang` from searching `/usr/lib` (though there may be a way to achieve this with `--sysroot` instead)
  - we do want to specify `--gcc-toolchain` even when using `libc++` instead of `libstdc++`
  - we should try to supply the C++ stdlib link and include flags (as well as `-stdlib=libc++` as part of cflags) to both `clang` and `clang++`
    + I'm _hoping_ this doesn't break any C code; hopefully there isn't any C code out there that's somehow banking on the compiler not having the C++ stdlib include directories
    + Another option is to mimic the language detection (based on file extension) that `clang` does and to set `isCxx` in `cc-wrapper` based on the files we see (but this seems fraught)

Ultimately `cc-wrapper`'s desire to be in charge of managing libc and the C++ stdlib put it at odds with it's goal of mimicking the behavior of `clang`/`clang++`; `clang` will, upon detecting C++ source files, add in the C++ stdlib directories which `cc-wrapper` does not. I'm proposing we have `cc-wrapper` unconditionally include the C++ stdlib dirs, which, while still not an exact replication of `clang`'s behavior, seems less likely to be observable in practice.

-----

Apologies, this turned into a bit of a rant; I'll open a separate issue/PR for this later and try to figure out whether ^ is practical.
